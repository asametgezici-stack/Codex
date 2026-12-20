import 'dart:async';
import 'package:universal_io/io.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

import '../providers/admin_auth_provider.dart';
import '../providers/home_provider.dart';
import '../providers/locale_provider.dart';
import '../providers/reading_provider.dart';
import '../providers/theme_mode_provider.dart';
import '../services/age_eligibility_service.dart';
import '../services/settings_service.dart';
import '../services/user_session_stream.dart';
import '../theme/mobile_folio_theme.dart';
import '../utils/codex_links.dart';
import '../widgets/common/app_version_badge.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/profile/change_password_dialog.dart';
import '../widgets/settings/application_dialogs.dart';
import '../widgets/settings/manage_subscription_dialog.dart';
import '../widgets/settings/settings_header.dart';
import '../widgets/skeleton/skeleton_loaders.dart';

import 'admin_screen.dart';
import 'blocked_users_screen.dart';
import 'book_club_screen.dart';
import 'codex_wrapped_screen.dart';
import 'edit_profile_screen.dart';
import 'growth_hub_screen.dart';
import 'help_support_screen.dart';
import 'legal_disclosure_screen.dart';
import 'my_subscriptions_screen.dart';
import 'notification_preferences_screen.dart';
import 'privacy_security_screen.dart';
import 'story_pricing_settings_screen.dart';
import 'wallet_screen.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  static const String _kReaderSizePref = 'codex_reader_size';
  static const String _kReaderFontPref = 'codex_reader_font_family';
  static const String _kReaderSurfacePref = 'codex_reader_surface';
  static const String _kContentLangPref = 'codex_content_language';

  final _service = SettingsService();
  final _searchController = TextEditingController();

  String _searchQuery = '';
  bool _isMinorByPrivateAccount = false;
  String? _privateBirthDate;
  double _readerFontSize = 18.0;
  String _readerFontFamily = 'Inter';
  String _readerSurface = 'parchment';
  int? _cacheSizeBytes;
  bool _clearingCache = false;
  bool _exportingData = false;
  bool _sendingEmailVerify = false;
  bool _updatingAdultMode = false;
  Timer? _fontSyncDebounce;

  @override
  void initState() {
    super.initState();
    _loadInitialPrefsAndAge();
  }

  @override
  void dispose() {
    _fontSyncDebounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadInitialPrefsAndAge() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedFontSize = prefs.getDouble(_kReaderSizePref);
      final savedFontFamily = prefs.getString(_kReaderFontPref);
      final savedSurface = prefs.getString(_kReaderSurfacePref);
      if (mounted) {
        setState(() {
          if (savedFontSize != null && savedFontSize >= 14 && savedFontSize <= 26) {
            _readerFontSize = savedFontSize;
          }
          if (savedFontFamily != null && savedFontFamily.isNotEmpty) {
            _readerFontFamily = savedFontFamily;
          }
          if (savedSurface != null && savedSurface.isNotEmpty) {
            _readerSurface = savedSurface;
          }
        });
      }
      if (savedFontSize != null && savedFontSize >= 14 && savedFontSize <= 26) {
        ref.read(readingSettingsProvider.notifier).setFontSize(savedFontSize);
      }
      if (savedFontFamily != null && savedFontFamily.isNotEmpty) {
        ref.read(readingSettingsProvider.notifier).setFontFamily(savedFontFamily);
      }
      if (savedSurface != null) {
        _applySurfaceToReaderProvider(savedSurface);
      }
    } catch (_) {}
    _refreshCacheSize();

    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;
    try {
      final privSnap = await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .collection('private')
          .doc('account')
          .get();
      final p = privSnap.data();
      if (p != null && mounted) {
        final level = (p['ageDeclarationLevel'] ?? '').toString().trim();
        final minAge = (p['ageDeclarationMinimum'] as num?)?.toInt();
        final age = AgeEligibilityService.calculateAgeFromBirthDate(
          p['birthDate'],
        );
        final isMinor = p['isMinor'] == true ||
            level == '13_plus' ||
            minAge == 13 ||
            (age != null && age < 18);
        setState(() {
          _isMinorByPrivateAccount = isMinor;
          _privateBirthDate = p['birthDate']?.toString();
        });
      }
    } catch (_) {}
  }

  bool _computeIsMinor(Map<String, dynamic>? userData) {
    if (_isMinorByPrivateAccount) return true;
    if (userData == null) return false;
    if (userData['isMinor'] == true) return true;
    final level = (userData['ageDeclarationLevel'] ?? '').toString().trim();
    if (level == '13_plus') return true;
    final minAge = (userData['ageDeclarationMinimum'] as num?)?.toInt();
    if (minAge == 13) return true;
    final age = AgeEligibilityService.calculateAgeFromBirthDate(
      userData['birthDate'] ?? _privateBirthDate,
    );
    return age != null && age < 18;
  }

  bool _matchesQuery(List<String?> fields) {
    final q = _searchQuery.trim().toLowerCase();
    if (q.isEmpty) return true;
    return fields.any(
      (f) => f != null && f.toLowerCase().contains(q),
    );
  }

  Future<void> _sendVerificationEmail() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null || _sendingEmailVerify) return;
    final l10n = AppLocalizations.of(context)!;
    setState(() => _sendingEmailVerify = true);
    try {
      await user.sendEmailVerification();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.webVerifyEmail),
          behavior: SnackBarBehavior.floating,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.errorOccurred(e.toString())),
          backgroundColor: context.folio.statusDanger,
          behavior: SnackBarBehavior.floating,
        ),
      );
    } finally {
      if (mounted) setState(() => _sendingEmailVerify = false);
    }
  }

  Future<void> _openEditProfile(Map<String, dynamic>? userData) async {
    final data = userData ?? const <String, dynamic>{};
    final rawGenres = data['favoriteGenres'] ?? data['genres'];
    final genres = rawGenres is List
        ? rawGenres.map((e) => e.toString()).toList()
        : <String>[];
    final birthDate =
        (data['birthDate'] ?? _privateBirthDate ?? '').toString().trim();
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => EditProfileScreen(
          currentName: (data['name'] ?? '').toString(),
          currentBio: (data['bio'] ?? '').toString(),
          currentTitle: (data['title'] ?? '').toString(),
          currentGenres: genres,
          currentLocation: (data['location'] ?? '').toString(),
          currentBirthDate: birthDate,
          currentWritingStyle: (data['writingStyle'] ?? '').toString(),
          currentInstagram: (data['instagram'] ?? '').toString(),
          currentTwitter: (data['twitter'] ?? '').toString(),
          currentTiktok: (data['tiktok'] ?? '').toString(),
          currentProfilePicUrl: (data['profilePic'] ?? '').toString(),
          currentCoverPicUrl: (data['coverPic'] ?? '').toString(),
          currentCustomUrl: (data['customUrl'] ?? '').toString(),
          currentCustomUrlTitle: (data['customUrlTitle'] ?? '').toString(),
        ),
      ),
    );
  }

  Future<void> _exportUserData() async {
    if (_exportingData) return;
    final l10n = AppLocalizations.of(context)!;
    setState(() => _exportingData = true);
    try {
      final jsonStr = await _service.exportAccountDataJson();
      if (kIsWeb) {
        await SharePlus.instance.share(
          ShareParams(
            text: jsonStr,
            subject: 'Codex Account Data Export',
          ),
        );
      } else {
        final dir = await getTemporaryDirectory();
        final ts = DateTime.now().millisecondsSinceEpoch;
        final file = File('${dir.path}/codex_account_data_$ts.json');
        await file.writeAsString(jsonStr);
        await SharePlus.instance.share(
          ShareParams(
            files: [XFile(file.path, mimeType: 'application/json')],
            subject: 'Codex Account Data Export',
          ),
        );
      }
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.settingsV2ExportDataDone),
          behavior: SnackBarBehavior.floating,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.errorOccurred(e.toString())),
          backgroundColor: context.folio.statusDanger,
          behavior: SnackBarBehavior.floating,
        ),
      );
    } finally {
      if (mounted) setState(() => _exportingData = false);
    }
  }

  Future<void> _refreshCacheSize() async {
    try {
      final bytes = await _service.estimateCacheSizeBytes();
      if (mounted) setState(() => _cacheSizeBytes = bytes);
    } catch (_) {}
  }

  String _formatCacheSize(int? bytes) {
    if (bytes == null) return '';
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }

  void _applySurfaceToReaderProvider(String surface) {
    final notifier = ref.read(readingSettingsProvider.notifier);
    switch (surface) {
      case 'paper':
        notifier.setTheme(const Color(0xFFFFFFFF), const Color(0xFF111827));
        break;
      case 'sepia':
        notifier.setTheme(const Color(0xFFF3E7D3), const Color(0xFF3E2C1C));
        break;
      case 'nocturnal':
        notifier.setTheme(const Color(0xFF0E1017), const Color(0xFFFAF7F2));
        break;
      case 'parchment':
      default:
        notifier.setTheme(const Color(0xFFFDFBF7), const Color(0xFF1F2937));
        break;
    }
  }

  Future<void> _onReaderFontFamilyChanged(String family, String uid) async {
    setState(() => _readerFontFamily = family);
    ref.read(readingSettingsProvider.notifier).setFontFamily(family);
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_kReaderFontPref, family);
      await FirebaseFirestore.instance.collection('users').doc(uid).set(
        {
          'readingPrefs': {'fontFamily': family},
        },
        SetOptions(merge: true),
      );
    } catch (_) {}
  }

  Future<void> _onReaderSurfaceChanged(String surface, String uid) async {
    setState(() => _readerSurface = surface);
    _applySurfaceToReaderProvider(surface);
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_kReaderSurfacePref, surface);
      await FirebaseFirestore.instance.collection('users').doc(uid).set(
        {
          'readingPrefs': {'surface': surface},
        },
        SetOptions(merge: true),
      );
    } catch (_) {}
  }

  Future<void> _clearCache() async {
    if (_clearingCache) return;
    final l10n = AppLocalizations.of(context)!;
    setState(() => _clearingCache = true);
    try {
      await _service.clearAppCache();
      await _refreshCacheSize();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.settingsV2CacheClearedMsg),
          behavior: SnackBarBehavior.floating,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.errorOccurred(e.toString())),
          backgroundColor: context.folio.statusDanger,
          behavior: SnackBarBehavior.floating,
        ),
      );
    } finally {
      if (mounted) setState(() => _clearingCache = false);
    }
  }

  Future<void> _toggleAdultMode(
    String uid,
    bool nextVal,
    bool isMinor,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    if (isMinor) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.settingsV2AdultFilterMinorLocked),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }
    if (_updatingAdultMode) return;
    setState(() => _updatingAdultMode = true);
    try {
      await FirebaseFirestore.instance.collection('users').doc(uid).set(
        {'isAdultMode': nextVal},
        SetOptions(merge: true),
      );
      ref.invalidate(adultStoriesProvider);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.errorOccurred(e.toString())),
          backgroundColor: context.folio.statusDanger,
          behavior: SnackBarBehavior.floating,
        ),
      );
    } finally {
      if (mounted) setState(() => _updatingAdultMode = false);
    }
  }

  void _onReaderFontChanged(double value, String uid) {
    final clamped = value.clamp(14.0, 26.0);
    setState(() => _readerFontSize = clamped);
    ref.read(readingSettingsProvider.notifier).setFontSize(clamped);
    _fontSyncDebounce?.cancel();
    _fontSyncDebounce = Timer(const Duration(milliseconds: 450), () async {
      try {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setDouble(_kReaderSizePref, clamped);
      } catch (_) {}
      try {
        await FirebaseFirestore.instance.collection('users').doc(uid).set(
          {
            'readingPrefs': {'fontSize': clamped.round()},
          },
          SetOptions(merge: true),
        );
      } catch (_) {}
    });
  }

  void _showLanguagePicker({
    required bool isAppLanguage,
    required String currentCode,
    required String uid,
  }) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    String filter = '';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: t.surfaceCard,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (context, setSheetState) {
          final q = filter.trim().toLowerCase();
          final filteredCodes = kSupportedLanguageCodes.where((code) {
            if (q.isEmpty) return true;
            final label = (kLanguageNames[code] ?? code).toLowerCase();
            return code.toLowerCase().contains(q) || label.contains(q);
          }).toList();

          return DraggableScrollableSheet(
            initialChildSize: 0.72,
            minChildSize: 0.45,
            maxChildSize: 0.92,
            expand: false,
            builder: (_, scrollController) => Column(
              children: [
                const SizedBox(height: 10),
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: t.borderSubtle,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 10),
                  child: Row(
                    children: [
                      Icon(
                        isAppLanguage
                            ? Icons.translate_rounded
                            : Icons.auto_stories_rounded,
                        color: t.signalCoral,
                        size: 20,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          isAppLanguage
                              ? l10n.settingsV2AppLanguageTitle
                              : l10n.settingsV2ContentLanguageTitle,
                          style: FolioTypography.display(
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                            color: t.inkPrimary,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.pop(ctx),
                        icon: Icon(Icons.close_rounded, color: t.inkMuted),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
                  child: TextField(
                    onChanged: (v) => setSheetState(() => filter = v),
                    style: FolioTypography.body(
                      fontSize: 14,
                      color: t.inkPrimary,
                    ),
                    decoration: InputDecoration(
                      hintText: l10n.settingsV2SearchHint,
                      hintStyle: FolioTypography.body(
                        fontSize: 13.5,
                        color: t.inkMuted,
                      ),
                      prefixIcon: Icon(
                        Icons.search_rounded,
                        color: t.inkMuted,
                        size: 19,
                      ),
                      filled: true,
                      fillColor: t.surfaceElevated,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide(color: t.borderSubtle),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide(color: t.borderSubtle),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide(color: t.signalCoral),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    controller: scrollController,
                    padding: const EdgeInsets.fromLTRB(12, 0, 12, 24),
                    itemCount: filteredCodes.length + (q.isEmpty ? 1 : 0),
                    itemBuilder: (_, index) {
                      if (q.isEmpty && index == 0) {
                        final selected = currentCode.isEmpty;
                        return _buildLanguageOptionTile(
                          label: isAppLanguage
                              ? l10n.settingsV2AppLanguageAuto
                              : l10n.settingsV2ContentLanguageAll,
                          codeBadge: isAppLanguage ? 'AUTO' : 'ALL',
                          selected: selected,
                          onTap: () async {
                            Navigator.pop(ctx);
                            if (isAppLanguage) {
                              await ref
                                  .read(localeProvider.notifier)
                                  .resetToSystem();
                            } else {
                              await _saveContentLanguage(uid, '');
                            }
                          },
                        );
                      }
                      final code = filteredCodes[q.isEmpty ? index - 1 : index];
                      final selected = currentCode == code;
                      return _buildLanguageOptionTile(
                        label: kLanguageNames[code] ?? code.toUpperCase(),
                        codeBadge: code.toUpperCase(),
                        selected: selected,
                        onTap: () async {
                          Navigator.pop(ctx);
                          if (isAppLanguage) {
                            await ref
                                .read(localeProvider.notifier)
                                .setLocale(code);
                          } else {
                            await _saveContentLanguage(uid, code);
                          }
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildLanguageOptionTile({
    required String label,
    required String codeBadge,
    required bool selected,
    required VoidCallback onTap,
  }) {
    final t = context.folio;
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 3),
      decoration: BoxDecoration(
        color: selected
            ? t.signalCoral.withValues(alpha: 0.12)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: selected
              ? t.signalCoral.withValues(alpha: 0.45)
              : Colors.transparent,
        ),
      ),
      child: ListTile(
        dense: true,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        onTap: onTap,
        title: Text(
          label,
          style: FolioTypography.body(
            fontSize: 14,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: t.inkPrimary,
          ),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              codeBadge,
              style: FolioTypography.mono(
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
                color: selected ? t.signalCoral : t.inkMuted,
              ),
            ),
            if (selected) ...[
              const SizedBox(width: 8),
              Icon(Icons.check_circle_rounded, color: t.signalCoral, size: 18),
            ],
          ],
        ),
      ),
    );
  }

  Future<void> _saveContentLanguage(String uid, String langCode) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (langCode.isEmpty) {
        await prefs.remove(_kContentLangPref);
      } else {
        await prefs.setString(_kContentLangPref, langCode);
      }
      await FirebaseFirestore.instance.collection('users').doc(uid).set(
        {'contentLanguage': langCode},
        SetOptions(merge: true),
      );
      ref.invalidate(contentLanguageProvider);
    } catch (e) {
      if (!mounted) return;
      final l10n = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.errorOccurred(e.toString())),
          backgroundColor: context.folio.statusDanger,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  Future<void> _logout(BuildContext context) async {
    final navigator = Navigator.of(context);
    await _service.logout();
    if (navigator.mounted) {
      navigator.popUntil((route) => route.isFirst);
    }
  }

  void _startDeleteProcess(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
          side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
        ),
        backgroundColor: t.surfaceCard,
        title: Text(
          l10n.deleteAccount,
          style: FolioTypography.display(
            color: t.statusDanger,
            fontWeight: FontWeight.w800,
            fontSize: 18,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.deleteAccountWarning,
              style: FolioTypography.body(
                fontSize: 14,
                height: 1.5,
                color: t.inkSecondary,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              l10n.settingsDeleteStoreNote,
              style: FolioTypography.body(
                fontSize: 12,
                height: 1.45,
                color: t.signalCoral,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(
              folioUpper(context, l10n.cancel),
              style: FolioTypography.body(
                fontWeight: FontWeight.w600,
                color: t.inkMuted,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              final currentUser = FirebaseAuth.instance.currentUser;
              final providers =
                  currentUser?.providerData.map((p) => p.providerId).toSet() ??
                      {};
              final hasPasswordProvider = providers.contains('password') &&
                  !providers.contains('apple.com') &&
                  !providers.contains('google.com');
              if (hasPasswordProvider) {
                _showPasswordConfirmation(context);
              } else {
                _showSocialDeleteConfirmation(context, providers);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: t.statusDanger,
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
              ),
            ),
            child: Text(
              l10n.continueBtn,
              style: FolioTypography.display(
                color: Colors.white,
                fontSize: 13.5,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showSocialDeleteConfirmation(
    BuildContext context,
    Set<String> providers,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final isApple = providers.contains('apple.com');
    bool isLoading = false;
    String? errorMessage;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
            side: BorderSide(
              color: t.borderSubtle,
              width: FolioMetrics.hairline,
            ),
          ),
          backgroundColor: t.surfaceCard,
          title: Text(
            l10n.securityCheck,
            style: FolioTypography.display(
              fontWeight: FontWeight.w800,
              fontSize: 18,
              color: t.inkPrimary,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                isApple
                    ? l10n.settingsDeleteReauthApple
                    : l10n.settingsDeleteReauthGoogle,
                style: FolioTypography.body(
                  fontSize: 14,
                  color: t.inkSecondary,
                ),
              ),
              if (errorMessage != null) ...[
                const SizedBox(height: 12),
                Text(
                  errorMessage!,
                  style: FolioTypography.body(
                    fontSize: 13,
                    color: t.statusDanger,
                  ),
                ),
              ],
              if (isLoading)
                Padding(
                  padding: const EdgeInsets.only(top: 16),
                  child: Center(
                    child: CircularProgressIndicator(color: t.statusDanger),
                  ),
                ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: isLoading ? null : () => Navigator.pop(ctx),
              child: Text(
                folioUpper(context, l10n.cancel),
                style: FolioTypography.body(
                  fontWeight: FontWeight.w600,
                  color: t.inkMuted,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: isLoading
                  ? null
                  : () async {
                      setState(() {
                        isLoading = true;
                        errorMessage = null;
                      });
                      final nav = Navigator.of(context);
                      try {
                        await _service.deleteAccount();
                        if (ctx.mounted) {
                          Navigator.pop(ctx);
                        }
                        if (!mounted) return;
                        nav.popUntil((route) => route.isFirst);
                      } catch (e) {
                        setState(() {
                          isLoading = false;
                          errorMessage = l10n.settingsVerificationDeleteFailed(
                            e.toString(),
                          );
                        });
                      }
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: t.statusDanger,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                ),
              ),
              child: Text(
                folioUpper(context, l10n.delete),
                style: FolioTypography.display(
                  color: Colors.white,
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showPasswordConfirmation(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final passwordController = TextEditingController();
    final t = context.folio;
    bool isLoading = false;
    String? errorMessage;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
            side: BorderSide(
              color: t.borderSubtle,
              width: FolioMetrics.hairline,
            ),
          ),
          backgroundColor: t.surfaceCard,
          title: Text(
            l10n.securityCheck,
            style: FolioTypography.display(
              fontWeight: FontWeight.w800,
              fontSize: 18,
              color: t.inkPrimary,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                l10n.enterPasswordConfirm,
                style: FolioTypography.body(
                  fontSize: 14,
                  color: t.inkSecondary,
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: passwordController,
                obscureText: true,
                style: FolioTypography.body(fontSize: 14, color: t.inkPrimary),
                decoration: InputDecoration(
                  labelText: l10n.password,
                  labelStyle: FolioTypography.body(
                    fontSize: 13,
                    color: t.inkMuted,
                  ),
                  errorText: errorMessage,
                  filled: true,
                  fillColor: t.surfaceElevated,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                    borderSide: BorderSide(color: t.borderSubtle),
                  ),
                ),
              ),
              if (isLoading)
                Padding(
                  padding: const EdgeInsets.only(top: 16),
                  child: Center(
                    child: CircularProgressIndicator(color: t.statusDanger),
                  ),
                ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: isLoading ? null : () => Navigator.pop(ctx),
              child: Text(
                folioUpper(context, l10n.cancel),
                style: FolioTypography.body(
                  fontWeight: FontWeight.w600,
                  color: t.inkMuted,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: isLoading
                  ? null
                  : () async {
                      setState(() {
                        isLoading = true;
                        errorMessage = null;
                      });
                      final nav = Navigator.of(context);
                      try {
                        await _service.deleteAccount(passwordController.text);
                        if (ctx.mounted) {
                          Navigator.pop(ctx);
                        }
                        if (!mounted) return;
                        nav.popUntil((route) => route.isFirst);
                      } on FirebaseAuthException catch (e) {
                        setState(() {
                          isLoading = false;
                          if (e.code == 'wrong-password' ||
                              e.code == 'invalid-credential' ||
                              e.code == 'INVALID_LOGIN_CREDENTIALS') {
                            errorMessage = l10n.passwordWrong;
                          } else {
                            errorMessage = l10n.settingsVerificationDeleteFailed(
                              e.message ?? e.code,
                            );
                          }
                        });
                      } catch (e) {
                        setState(() {
                          isLoading = false;
                          errorMessage = l10n.settingsVerificationDeleteFailed(
                            e.toString(),
                          );
                        });
                      }
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: t.statusDanger,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                ),
              ),
              child: Text(
                folioUpper(context, l10n.delete),
                style: FolioTypography.display(
                  color: Colors.white,
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    ).whenComplete(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        passwordController.dispose();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final user = FirebaseAuth.instance.currentUser;
    final t = context.folio;

    if (user == null) {
      return Scaffold(
        backgroundColor: t.bgCanvas,
        body: Center(
          child: CircularProgressIndicator(color: t.signalCoral),
        ),
      );
    }

    final currentLocale = ref.watch(localeProvider);
    final appLangCode = currentLocale?.languageCode ?? '';
    final appLangLabel = appLangCode.isEmpty
        ? l10n.settingsV2AppLanguageAuto
        : (kLanguageNames[appLangCode] ?? appLangCode.toUpperCase());

    final providers = user.providerData.map((p) => p.providerId).toSet();
    final hasPasswordProvider = providers.contains('password');
    final showEmailVerifyBanner =
        hasPasswordProvider && !user.emailVerified && (user.email ?? '').isNotEmpty;

    return Scaffold(
      backgroundColor: t.bgCanvas,
      appBar: AppBar(
        backgroundColor: t.bgCanvas,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leadingWidth: Navigator.canPop(context) ? 58 : 0,
        leading: Navigator.canPop(context)
            ? Padding(
                padding: const EdgeInsets.only(left: 14, top: 8, bottom: 8),
                child: FolioIconButton(
                  icon: Icons.arrow_back_rounded,
                  size: 40,
                  onPressed: () => Navigator.pop(context),
                ),
              )
            : null,
        title: Row(
          children: [
            Flexible(
              child: FolioMonoBadge(
                label: folioUpper(context, l10n.settings),
                backgroundColor: t.surfaceElevated,
                textColor: t.inkPrimary,
                borderColor: t.borderSubtle,
                fontSize: 12.5,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 5,
                ),
              ),
            ),
          ],
        ),
        centerTitle: false,
      ),
      body: StreamBuilder<DocumentSnapshot>(
        stream: UserSessionStream.instance.streamFor(user.uid),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const SingleChildScrollView(
              child: SearchResultSkeleton(count: 6),
            );
          }

          final userData = snapshot.data!.data() as Map<String, dynamic>?;
          final staffAccess = StaffAccess.fromUserData(userData);
          final bool isAdmin = staffAccess.isStaff;
          final bool isVerified = userData?['isVerified'] == true;
          final bool isVerRequested = userData?['verificationRequested'] == true;
          final bool isSubscribed = userData?['isSubscribedAuthor'] == true;
          final bool isSubRequested = userData?['subscriptionRequested'] == true;
          final bool isMinor = _computeIsMinor(userData);
          final bool adultMode = !isMinor && userData?['isAdultMode'] == true;
          final String contentLangCode =
              (userData?['contentLanguage'] ?? '').toString().trim();
          final String contentLangLabel = contentLangCode.isEmpty
              ? l10n.settingsV2ContentLanguageAll
              : (kLanguageNames[contentLangCode] ??
                  contentLangCode.toUpperCase());

          // Build searchable section items
          final accountTiles = <Widget>[
            if (_matchesQuery([l10n.editProfileTitle, l10n.settingsV2SectionAccount]))
              _buildSettingTile(
                icon: Icons.person_outline_rounded,
                iconColor: t.signalCoral,
                title: l10n.editProfileTitle,
                onTap: () => _openEditProfile(userData),
              ),
            if (_matchesQuery([l10n.mySubscriptionsTitle]))
              _buildSettingTile(
                icon: Icons.subscriptions_rounded,
                iconColor: Colors.amber,
                title: l10n.mySubscriptionsTitle,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => MySubscriptionsScreen(currentUserId: user.uid),
                  ),
                ),
              ),
            if (_matchesQuery([
              hasPasswordProvider
                  ? l10n.changePassword
                  : l10n.settingsAddPasswordTitle,
              l10n.settingsAddPasswordDesc,
            ]))
              _buildSettingTile(
                icon: Icons.lock_reset_rounded,
                iconColor: Colors.blueAccent,
                title: hasPasswordProvider
                    ? l10n.changePassword
                    : l10n.settingsAddPasswordTitle,
                subtitle: hasPasswordProvider ? null : l10n.settingsAddPasswordDesc,
                onTap: () => showDialog(
                  context: context,
                  builder: (_) => const ChangePasswordDialog(),
                ),
              ),
            if (_matchesQuery([
              l10n.settingsV2ExportDataTitle,
              l10n.settingsV2ExportDataSubtitle,
              'KVKK',
              'GDPR',
              'JSON',
            ]))
              _buildSettingTile(
                icon: Icons.download_rounded,
                iconColor: Colors.teal,
                title: l10n.settingsV2ExportDataTitle,
                subtitle: l10n.settingsV2ExportDataSubtitle,
                trailing: _exportingData
                    ? SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: t.signalCoral,
                        ),
                      )
                    : null,
                onTap: _exportingData ? null : _exportUserData,
              ),
          ];

          final languageContentTiles = <Widget>[
            if (_matchesQuery([
              l10n.settingsV2AppLanguageTitle,
              appLangLabel,
              'language',
              'dil',
            ]))
              _buildSettingTile(
                icon: Icons.translate_rounded,
                iconColor: t.signalCoral,
                title: l10n.settingsV2AppLanguageTitle,
                subtitle: appLangLabel,
                onTap: () => _showLanguagePicker(
                  isAppLanguage: true,
                  currentCode: appLangCode,
                  uid: user.uid,
                ),
              ),
            if (_matchesQuery([
              l10n.settingsV2ContentLanguageTitle,
              contentLangLabel,
              'story language',
            ]))
              _buildSettingTile(
                icon: Icons.auto_stories_rounded,
                iconColor: Colors.indigoAccent,
                title: l10n.settingsV2ContentLanguageTitle,
                subtitle: contentLangLabel,
                onTap: () => _showLanguagePicker(
                  isAppLanguage: false,
                  currentCode: contentLangCode,
                  uid: user.uid,
                ),
              ),
            if (_matchesQuery([
              l10n.webShowAdultContentToggle,
              l10n.webShowAdultContentDesc,
              '18+',
              '+18',
            ]))
              _buildAdultModeTile(
                l10n: l10n,
                uid: user.uid,
                isMinor: isMinor,
                adultMode: adultMode,
              ),
          ];

          final appearanceTiles = <Widget>[
            if (_matchesQuery([
              l10n.themeTitle,
              l10n.themeSystem,
              l10n.themeLight,
              l10n.themeDark,
              l10n.appearance,
            ]))
              _buildThemeModeTile(l10n),
            if (_matchesQuery([
              l10n.settingsV2ReadingDefaultsTitle,
              l10n.fontSize,
              'font',
              'text',
            ]))
              _buildReadingFontSizeTile(l10n, user.uid),
          ];

          final privacyNotifTiles = <Widget>[
            if (_matchesQuery([
              l10n.privacySafetyCenterTitle,
              'dm',
              'privacy',
              'gizlilik',
            ]))
              _buildSettingTile(
                icon: Icons.shield_outlined,
                iconColor: Colors.teal,
                title: l10n.privacySafetyCenterTitle,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const PrivacySecurityScreen(),
                  ),
                ),
              ),
            if (_matchesQuery([
              l10n.settingsV2NotificationsTitle,
              l10n.settingsV2NotificationsSubtitle,
              'bildirim',
            ]))
              _buildSettingTile(
                icon: Icons.notifications_active_outlined,
                iconColor: t.signalCoral,
                title: l10n.settingsV2NotificationsTitle,
                subtitle: l10n.settingsV2NotificationsSubtitle,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const NotificationPreferencesScreen(),
                  ),
                ),
              ),
            if (_matchesQuery([
              l10n.webBlockedUsersTitle,
              l10n.webBlockedUsersDesc,
              l10n.blockUser,
            ]))
              _buildSettingTile(
                icon: Icons.block_rounded,
                iconColor: Colors.redAccent,
                title: l10n.webBlockedUsersTitle,
                subtitle: l10n.webBlockedUsersDesc,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const BlockedUsersScreen(),
                  ),
                ),
              ),
          ];

          final incomeTiles = <Widget>[
            if (_matchesQuery([
              isSubscribed
                  ? l10n.manageSubscription
                  : (isSubRequested
                      ? l10n.subscriptionPending
                      : l10n.subscriptionApply),
              l10n.incomeSection,
            ]))
              _buildSettingTile(
                icon: Icons.stars_rounded,
                iconColor: isSubscribed
                    ? Colors.amber
                    : (isSubRequested ? Colors.orange : Colors.grey),
                title: isSubscribed
                    ? l10n.manageSubscription
                    : (isSubRequested
                        ? l10n.subscriptionPending
                        : l10n.subscriptionApply),
                subtitle: isSubscribed ? l10n.subscriptionRevenue : null,
                onTap: () {
                  if (isSubscribed) {
                    showDialog(
                      context: context,
                      builder: (_) => ManageSubscriptionDialog(
                        userData: userData ?? {},
                        userId: user.uid,
                      ),
                    );
                  } else if (!isSubRequested) {
                    showDialog(
                      context: context,
                      builder: (_) => SubscriptionDialog(
                        userData: userData,
                        userId: user.uid,
                      ),
                    );
                  }
                },
              ),
            if (isSubscribed &&
                _matchesQuery([l10n.mySubscribers, l10n.mySubscribersDesc]))
              _buildSettingTile(
                icon: Icons.people_alt_rounded,
                iconColor: Colors.deepOrangeAccent,
                title: l10n.mySubscribers,
                subtitle: l10n.mySubscribersDesc,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => MySubscriptionsScreen(
                      currentUserId: user.uid,
                      initialTabIndex: 1,
                    ),
                  ),
                ),
              ),
            if (_matchesQuery([
              isVerified
                  ? l10n.verificationActive
                  : (isVerRequested
                      ? l10n.verificationPending
                      : l10n.verificationApply),
            ]))
              _buildSettingTile(
                icon: Icons.verified_rounded,
                iconColor: isVerified
                    ? t.signalCoral
                    : (isVerRequested ? Colors.orange : Colors.grey),
                title: isVerified
                    ? l10n.verificationActive
                    : (isVerRequested
                        ? l10n.verificationPending
                        : l10n.verificationApply),
                trailing: isVerified
                    ? Icon(Icons.verified_rounded, color: t.signalCoral, size: 20)
                    : null,
                onTap: (isVerified || isVerRequested)
                    ? null
                    : () => showDialog(
                          context: context,
                          builder: (_) => VerificationDialog(
                            userData: userData,
                            userId: user.uid,
                          ),
                        ),
              ),
            if (_matchesQuery([
              l10n.storyPricingSettings,
              l10n.premiumBolumlerUcretDuzenle,
            ]))
              _buildSettingTile(
                icon: Icons.price_change_rounded,
                iconColor: Colors.teal,
                title: l10n.storyPricingSettings,
                subtitle: l10n.premiumBolumlerUcretDuzenle,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const StoryPricingSettingsScreen(),
                  ),
                ),
              ),
            if (_matchesQuery([l10n.writerWallet]))
              _buildSettingTile(
                icon: Icons.account_balance_wallet_rounded,
                iconColor: Colors.orange,
                title: l10n.writerWallet,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const WalletScreen()),
                ),
              ),
          ];

          final featureTiles = <Widget>[
            if (_matchesQuery([l10n.codexWrapped1, l10n.codexWrappedDesc]))
              _buildSettingTile(
                icon: Icons.auto_awesome_rounded,
                iconColor: Colors.orangeAccent,
                title: l10n.codexWrapped1,
                subtitle: l10n.codexWrappedDesc,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const CodexWrappedScreen()),
                ),
              ),
            if (_matchesQuery([
              l10n.readingChallenges,
              l10n.readingChallengesDesc,
            ]))
              _buildSettingTile(
                icon: Icons.emoji_events_rounded,
                iconColor: Colors.amber,
                title: l10n.readingChallenges,
                subtitle: l10n.readingChallengesDesc,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const GrowthHubScreen(initialTab: 0),
                  ),
                ),
              ),
            if (_matchesQuery([l10n.writingStreak, l10n.writingStreakDesc]))
              _buildSettingTile(
                icon: Icons.local_fire_department_rounded,
                iconColor: Colors.deepOrange,
                title: l10n.writingStreak,
                subtitle: l10n.writingStreakDesc,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const GrowthHubScreen(initialTab: 2),
                  ),
                ),
              ),
            if (_matchesQuery([l10n.bookClubs, l10n.bookClubsDesc]))
              _buildSettingTile(
                icon: Icons.groups_rounded,
                iconColor: Colors.teal,
                title: l10n.bookClubs,
                subtitle: l10n.bookClubsDesc,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const BookClubScreen()),
                ),
              ),
            if (_matchesQuery([
              l10n.writingMarathon,
              l10n.writingMarathonDesc,
            ]))
              _buildSettingTile(
                icon: Icons.edit_note_rounded,
                iconColor: Colors.indigoAccent,
                title: l10n.writingMarathon,
                subtitle: l10n.writingMarathonDesc,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const GrowthHubScreen(initialTab: 3),
                  ),
                ),
              ),
          ];

          final storageSupportTiles = <Widget>[
            if (_matchesQuery([
              l10n.settingsV2CacheTitle,
              l10n.settingsV2CacheSubtitle,
              l10n.settingsV2CacheClearBtn,
            ]))
              _buildSettingTile(
                icon: Icons.cleaning_services_rounded,
                iconColor: Colors.blueGrey,
                title: l10n.settingsV2CacheTitle,
                subtitle: _cacheSizeBytes != null
                    ? '${l10n.settingsV2CacheSubtitle} · ${_formatCacheSize(_cacheSizeBytes)}'
                    : l10n.settingsV2CacheSubtitle,
                trailing: TextButton(
                  onPressed: _clearingCache ? null : _clearCache,
                  style: TextButton.styleFrom(
                    backgroundColor: t.surfaceElevated,
                    foregroundColor: t.inkPrimary,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                      side: BorderSide(color: t.borderSubtle),
                    ),
                  ),
                  child: _clearingCache
                      ? SizedBox(
                          width: 14,
                          height: 14,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: t.signalCoral,
                          ),
                        )
                      : Text(
                          l10n.settingsV2CacheClearBtn,
                          style: FolioTypography.body(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            color: t.inkPrimary,
                          ),
                        ),
                ),
                onTap: _clearingCache ? null : _clearCache,
              ),
            if (_matchesQuery([l10n.helpSupport, 'faq', 'destek']))
              _buildSettingTile(
                icon: Icons.help_outline_rounded,
                iconColor: t.signalCoral,
                title: l10n.helpSupport,
                subtitle: l10n.settingsV2SupportFormTitle,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const HelpSupportScreen()),
                ),
              ),
            if (_matchesQuery([
              l10n.legalAndDisclaimer,
              l10n.paraKazanmaSatinAlmaVeSorumluluklar,
            ]))
              _buildSettingTile(
                icon: Icons.gavel_rounded,
                iconColor: Colors.deepOrange,
                title: l10n.legalAndDisclaimer,
                subtitle: l10n.paraKazanmaSatinAlmaVeSorumluluklar,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const LegalDisclosureScreen(),
                  ),
                ),
              ),
            if (_matchesQuery([l10n.privacyPolicyTitle]))
              _buildSettingTile(
                icon: Icons.privacy_tip_outlined,
                iconColor: Colors.blueGrey,
                title: l10n.privacyPolicyTitle,
                subtitle: CodexLinks.privacyUrl,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => LegalDocumentViewerScreen(
                      title: l10n.privacyPolicyTitle,
                      content: l10n.privacyPolicyContent,
                      webUrl: CodexLinks.privacyUrl,
                    ),
                  ),
                ),
              ),
            if (_matchesQuery([l10n.termsOfUseTitle]))
              _buildSettingTile(
                icon: Icons.article_outlined,
                iconColor: Colors.blueGrey,
                title: l10n.termsOfUseTitle,
                subtitle: CodexLinks.termsUrl,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => LegalDocumentViewerScreen(
                      title: l10n.termsOfUseTitle,
                      content: l10n.termsOfUseContent,
                      webUrl: CodexLinks.termsUrl,
                    ),
                  ),
                ),
              ),
            if (_matchesQuery([l10n.webRules, l10n.communityRulesTitle]))
              _buildSettingTile(
                icon: Icons.rule_rounded,
                iconColor: Colors.teal,
                title: l10n.webRules,
                subtitle: CodexLinks.rulesUrl,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => LegalDocumentViewerScreen(
                      title: l10n.communityRulesTitle,
                      content: l10n.communityRulesContent,
                      webUrl: CodexLinks.rulesUrl,
                    ),
                  ),
                ),
              ),
            if (_matchesQuery([l10n.codexWebPromoTitle, l10n.codexWebPromoDesc]))
              _buildSettingTile(
                icon: Icons.language_rounded,
                iconColor: Colors.deepOrange,
                title: l10n.codexWebPromoTitle,
                subtitle: l10n.codexWebPromoDesc,
                onTap: () => CodexLinks.openExternal(CodexLinks.baseUrl),
              ),
            if (_matchesQuery([l10n.logout]))
              _buildSettingTile(
                icon: Icons.logout_rounded,
                iconColor: Colors.orange,
                title: l10n.logout,
                trailing: const SizedBox.shrink(),
                onTap: () => _logout(context),
              ),
            if (_matchesQuery([l10n.deleteAccount]))
              _buildSettingTile(
                icon: Icons.delete_forever_rounded,
                iconColor: Colors.red,
                title: l10n.deleteAccount,
                isDestructive: true,
                trailing: const SizedBox.shrink(),
                onTap: () => _startDeleteProcess(context),
              ),
          ];

          return ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            physics: const BouncingScrollPhysics(),
            children: [
              SettingsHeader(
                userData: userData,
                onEditProfile: () => _openEditProfile(userData),
                showEmailVerifyBanner: showEmailVerifyBanner,
                sendingVerification: _sendingEmailVerify,
                onSendEmailVerification: _sendVerificationEmail,
              ),
              _buildSearchBar(l10n),
              if (isAdmin &&
                  _matchesQuery([l10n.adminPanel, l10n.adminPanelSubtitle]))
                _buildAdminPanel(l10n),
              if (accountTiles.isNotEmpty) ...[
                _buildSectionTitle(l10n.settingsV2SectionAccount),
                _buildSettingCard(accountTiles),
              ],
              if (languageContentTiles.isNotEmpty) ...[
                _buildSectionTitle(l10n.settingsV2SectionLanguageContent),
                _buildSettingCard(languageContentTiles),
              ],
              if (appearanceTiles.isNotEmpty) ...[
                _buildSectionTitle(l10n.settingsV2SectionAppearanceReading),
                _buildSettingCard(appearanceTiles),
              ],
              if (privacyNotifTiles.isNotEmpty) ...[
                _buildSectionTitle(l10n.settingsV2SectionPrivacyNotif),
                _buildSettingCard(privacyNotifTiles),
              ],
              if (incomeTiles.isNotEmpty) ...[
                _buildSectionTitle(l10n.incomeSection),
                _buildSettingCard(incomeTiles),
              ],
              if (featureTiles.isNotEmpty) ...[
                _buildSectionTitle(l10n.featuresSection),
                _buildSettingCard(featureTiles),
              ],
              if (storageSupportTiles.isNotEmpty) ...[
                _buildSectionTitle(l10n.settingsV2SectionStorageSupport),
                _buildSettingCard(storageSupportTiles),
              ],
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () => CodexLinks.openExternal(CodexLinks.baseUrl),
                    child: Text(
                      CodexLinks.domain,
                      style: FolioTypography.mono(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: t.inkMuted.withValues(alpha: 0.78),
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
                    showBuildByDefault: false,
                    alignment: Alignment.center,
                    padding: EdgeInsets.zero,
                    fontSize: 11,
                  ),
                ],
              ),
              const SizedBox(height: 36),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSearchBar(AppLocalizations l10n) {
    final t = context.folio;
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: TextField(
        controller: _searchController,
        onChanged: (v) => setState(() => _searchQuery = v),
        style: FolioTypography.body(fontSize: 14, color: t.inkPrimary),
        decoration: InputDecoration(
          hintText: l10n.settingsV2SearchHint,
          hintStyle: FolioTypography.body(fontSize: 13.5, color: t.inkMuted),
          prefixIcon: Icon(Icons.search_rounded, color: t.inkMuted, size: 19),
          suffixIcon: _searchQuery.isNotEmpty
              ? IconButton(
                  icon: Icon(Icons.close_rounded, color: t.inkMuted, size: 18),
                  onPressed: () {
                    _searchController.clear();
                    setState(() => _searchQuery = '');
                  },
                )
              : null,
          filled: true,
          fillColor: t.surfaceCard,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 11,
          ),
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
            borderSide: BorderSide(color: t.signalCoral, width: 1.2),
          ),
        ),
      ),
    );
  }

  Widget _buildAdultModeTile({
    required AppLocalizations l10n,
    required String uid,
    required bool isMinor,
    required bool adultMode,
  }) {
    final t = context.folio;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: (isMinor ? Colors.amber : Colors.deepOrange)
                      .withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius - 2),
                  border: Border.all(
                    color: (isMinor ? Colors.amber : Colors.deepOrange)
                        .withValues(alpha: 0.28),
                    width: FolioMetrics.hairline,
                  ),
                ),
                child: Icon(
                  isMinor ? Icons.verified_user_rounded : Icons.eighteen_up_rating_rounded,
                  color: isMinor ? Colors.amber.shade700 : Colors.deepOrange,
                  size: 19,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.webShowAdultContentToggle,
                      style: FolioTypography.display(
                        fontWeight: FontWeight.w700,
                        fontSize: 14.5,
                        color: t.inkPrimary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      isMinor
                          ? l10n.settingsV2AdultFilterMinorLocked
                          : l10n.webShowAdultContentDesc,
                      style: FolioTypography.body(
                        fontSize: 12,
                        color: isMinor ? t.signalCoral : t.inkMuted,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Switch.adaptive(
                value: adultMode,
                activeTrackColor: t.signalCoral,
                onChanged: (isMinor || _updatingAdultMode)
                    ? null
                    : (val) => _toggleAdultMode(uid, val, isMinor),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildReadingFontSizeTile(AppLocalizations l10n, String uid) {
    final t = context.folio;
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 12, 18, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Divider(color: t.borderSubtle, height: 1),
          const SizedBox(height: 14),
          Row(
            children: [
              Icon(Icons.format_size_rounded, size: 19, color: t.signalCoral),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  l10n.settingsV2ReadingDefaultsTitle,
                  style: FolioTypography.display(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w700,
                    color: t.inkPrimary,
                  ),
                ),
              ),
              FolioMonoBadge(
                label: '${_readerFontSize.round()} PX',
                backgroundColor: t.signalCoral.withValues(alpha: 0.14),
                textColor: t.signalCoral,
                borderColor: t.signalCoral.withValues(alpha: 0.30),
              ),
            ],
          ),
          const SizedBox(height: 8),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: t.signalCoral,
              inactiveTrackColor: t.surfaceElevated,
              thumbColor: t.signalCoral,
              overlayColor: t.signalCoral.withValues(alpha: 0.16),
            ),
            child: Slider(
              value: _readerFontSize,
              min: 14,
              max: 26,
              divisions: 12,
              onChanged: (v) => _onReaderFontChanged(v, uid),
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: _readerSurface == 'nocturnal'
                  ? const Color(0xFF0E1017)
                  : _readerSurface == 'sepia'
                      ? const Color(0xFFF3E7D3)
                      : _readerSurface == 'paper'
                          ? const Color(0xFFFFFFFF)
                          : const Color(0xFFFDFBF7),
              borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
              border: Border.all(
                color: t.borderSubtle,
                width: FolioMetrics.hairline,
              ),
            ),
            child: Text(
              l10n.settingsV2ReadingSampleText,
              style: (_readerFontFamily == 'Playfair Display'
                      ? FolioTypography.display(
                          fontSize: _readerFontSize,
                          fontWeight: FontWeight.w500,
                          height: 1.5,
                          color: _readerSurface == 'nocturnal'
                              ? const Color(0xFFFAF7F2)
                              : _readerSurface == 'sepia'
                                  ? const Color(0xFF3E2C1C)
                                  : const Color(0xFF1F2937),
                        )
                      : _readerFontFamily == 'JetBrains Mono'
                          ? FolioTypography.mono(
                              fontSize: (_readerFontSize - 1).clamp(13.0, 24.0),
                              fontWeight: FontWeight.w500,
                              height: 1.5,
                              color: _readerSurface == 'nocturnal'
                                  ? const Color(0xFFFAF7F2)
                                  : _readerSurface == 'sepia'
                                      ? const Color(0xFF3E2C1C)
                                      : const Color(0xFF1F2937),
                            )
                          : FolioTypography.body(
                              fontSize: _readerFontSize,
                              fontWeight: FontWeight.w500,
                              height: 1.5,
                              color: _readerSurface == 'nocturnal'
                                  ? const Color(0xFFFAF7F2)
                                  : _readerSurface == 'sepia'
                                      ? const Color(0xFF3E2C1C)
                                      : const Color(0xFF1F2937),
                            )),
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: const ['Inter', 'Playfair Display', 'JetBrains Mono'].map((font) {
              final selected = _readerFontFamily == font;
              return GestureDetector(
                onTap: () => _onReaderFontFamilyChanged(font, uid),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 160),
                  padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
                  decoration: BoxDecoration(
                    color: selected
                        ? t.signalCoral.withValues(alpha: 0.14)
                        : t.surfaceElevated,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: selected ? t.signalCoral : t.borderSubtle,
                      width: selected ? 1.2 : FolioMetrics.hairline,
                    ),
                  ),
                  child: Text(
                    font == 'Playfair Display'
                        ? 'Serif'
                        : font == 'JetBrains Mono'
                            ? 'Mono'
                            : 'Sans',
                    style: FolioTypography.mono(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: selected ? t.signalCoral : t.inkSecondary,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              ('parchment', const Color(0xFFFDFBF7), const Color(0xFF1F2937)),
              ('paper', const Color(0xFFFFFFFF), const Color(0xFF111827)),
              ('sepia', const Color(0xFFF3E7D3), const Color(0xFF3E2C1C)),
              ('nocturnal', const Color(0xFF0E1017), const Color(0xFFFAF7F2)),
            ].map((entry) {
              final (id, bg, fg) = entry;
              final selected = _readerSurface == id;
              return Padding(
                padding: const EdgeInsets.only(right: 10),
                child: GestureDetector(
                  onTap: () => _onReaderSurfaceChanged(id, uid),
                  child: Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      color: bg,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: selected ? t.signalCoral : t.borderSubtle,
                        width: selected ? 2.4 : 1.0,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        'Aa',
                        style: FolioTypography.body(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: fg,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildAdminPanel(AppLocalizations l10n) {
    final t = context.folio;
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      decoration: BoxDecoration(
        color: t.contrastBlock,
        borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
        border: Border.all(
          color: t.signalCoral.withValues(alpha: 0.45),
          width: 1.2,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AdminScreen()),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: t.signalCoral.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                    border: Border.all(
                      color: t.signalCoral.withValues(alpha: 0.35),
                      width: FolioMetrics.hairline,
                    ),
                  ),
                  child: Icon(
                    Icons.admin_panel_settings_rounded,
                    color: t.signalCoral,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.adminPanel,
                        style: FolioTypography.display(
                          color: t.contrastInk,
                          fontWeight: FontWeight.w800,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        l10n.adminPanelSubtitle,
                        style: FolioTypography.body(
                          color: t.contrastInk.withValues(alpha: 0.72),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 15,
                  color: t.contrastInk.withValues(alpha: 0.5),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) => Padding(
        padding: const EdgeInsets.only(left: 2, bottom: 8, top: 6),
        child: FolioSectionHeader(
          title: title,
          padding: EdgeInsets.zero,
        ),
      );

  Widget _buildSettingCard(List<Widget> children) {
    final t = context.folio;
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      decoration: BoxDecoration(
        color: t.surfaceCard,
        borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
        border: Border.all(
          color: t.borderSubtle,
          width: FolioMetrics.hairline,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(children: children),
    );
  }

  Widget _buildThemeModeTile(AppLocalizations l10n) {
    final mode = ref.watch(themeModeProvider);
    final t = context.folio;
    final options = [
      (ThemeMode.system, l10n.themeSystem, Icons.brightness_auto_rounded),
      (ThemeMode.light, l10n.themeLight, Icons.light_mode_rounded),
      (ThemeMode.dark, l10n.themeDark, Icons.dark_mode_rounded),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.palette_outlined, size: 19, color: t.signalCoral),
              const SizedBox(width: 10),
              Text(
                l10n.themeTitle,
                style: FolioTypography.display(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: t.inkPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: t.surfaceElevated,
              borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
              border: Border.all(
                color: t.borderSubtle,
                width: FolioMetrics.hairline,
              ),
            ),
            child: Row(
              children: options.map((opt) {
                final (optMode, optLabel, optIcon) = opt;
                final selected = mode == optMode;
                return Expanded(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () =>
                        ref.read(themeModeProvider.notifier).setMode(optMode),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      decoration: BoxDecoration(
                        color: selected ? t.contrastBlock : Colors.transparent,
                        borderRadius: BorderRadius.circular(
                          FolioMetrics.midRadius - 4,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            optIcon,
                            size: 15,
                            color: selected ? t.contrastInk : t.inkSecondary,
                          ),
                          const SizedBox(width: 6),
                          Flexible(
                            child: Text(
                              optLabel,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: FolioTypography.mono(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: selected ? t.contrastInk : t.inkSecondary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingTile({
    required IconData icon,
    required Color iconColor,
    required String title,
    String? subtitle,
    Widget? trailing,
    VoidCallback? onTap,
    bool isDestructive = false,
  }) {
    final t = context.folio;
    final effectiveColor = isDestructive ? t.statusDanger : iconColor;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
          child: Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: effectiveColor.withValues(alpha: 0.12),
                  borderRadius:
                      BorderRadius.circular(FolioMetrics.midRadius - 2),
                  border: Border.all(
                    color: effectiveColor.withValues(alpha: 0.24),
                    width: FolioMetrics.hairline,
                  ),
                ),
                child: Icon(icon, color: effectiveColor, size: 19),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: FolioTypography.display(
                        fontWeight: FontWeight.w700,
                        fontSize: 14.5,
                        color: isDestructive ? t.statusDanger : t.inkPrimary,
                      ),
                    ),
                    if (subtitle != null && subtitle.isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: FolioTypography.body(
                          fontSize: 12,
                          color: t.inkMuted,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 8),
              trailing ??
                  Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 13,
                    color: t.inkMuted,
                  ),
            ],
          ),
        ),
      ),
    );
  }
}
