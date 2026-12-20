import 'package:cloud_functions/cloud_functions.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart'
    show kIsWeb, defaultTargetPlatform, TargetPlatform;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../services/founding_author_service.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/auth/login_dialog.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';

class FoundingAuthorScreen extends StatefulWidget {
  const FoundingAuthorScreen({super.key});

  @override
  State<FoundingAuthorScreen> createState() => _FoundingAuthorScreenState();
}

class _FoundingAuthorScreenState extends State<FoundingAuthorScreen> {
  static const Color _midnightCharcoal = Color(0xFF0E1017);
  static const Color _codexOrange = Color(0xFFF97316);
  static const Color _goldAccent = Color(0xFFF59E0B);
  static const Color _warmIvory = Color(0xFFFAF7F2);

  final _formKey = GlobalKey<FormState>();
  final _booksCtrl = TextEditingController();
  final _socialsCtrl = TextEditingController();
  final _otherPlatformCtrl = TextEditingController();
  final _printUrlCtrl = TextEditingController();
  final _noteCtrl = TextEditingController();

  final Set<String> _selectedPlatforms = {};
  bool _otherPlatformSelected = false;

  FoundingAuthorStatus _status = const FoundingAuthorStatus();
  bool _loading = true;
  bool _submitting = false;
  String? _loadError;
  bool _formHydrated = false;

  @override
  void initState() {
    super.initState();
    _loadStatus();
  }

  @override
  void dispose() {
    _booksCtrl.dispose();
    _socialsCtrl.dispose();
    _otherPlatformCtrl.dispose();
    _printUrlCtrl.dispose();
    _noteCtrl.dispose();
    super.dispose();
  }

  void _prefillFromApplication(FoundingAuthorApplication? app) {
    if (app == null || _formHydrated) return;
    _formHydrated = true;
    _booksCtrl.text = app.previousBooks;
    _socialsCtrl.text = app.socialLinks.join('\n');
    _printUrlCtrl.text = app.printBookSalesUrl;
    _noteCtrl.text = app.authorNote;

    _selectedPlatforms.clear();
    final customPlatforms = <String>[];
    for (final p in app.publishedPlatforms) {
      if (FoundingAuthorService.publishingPlatformChoices.contains(p)) {
        _selectedPlatforms.add(p);
      } else if (p.isNotEmpty) {
        customPlatforms.add(p);
      }
    }
    if (customPlatforms.isNotEmpty) {
      _otherPlatformSelected = true;
      _otherPlatformCtrl.text = customPlatforms.join(', ');
    }
  }

  Future<void> _loadStatus({bool silent = false}) async {
    if (!silent && mounted) {
      setState(() {
        _loading = true;
        _loadError = null;
      });
    }
    try {
      final status = await FoundingAuthorService.instance.getStatus();
      if (!mounted) return;
      if (status.application != null &&
          (status.foundingAuthorStatus == 'rejected' ||
              status.foundingAuthorStatus == 'revoked')) {
        _prefillFromApplication(status.application);
      }
      setState(() {
        _status = status;
        _loading = false;
        _loadError = null;
      });
    } on FirebaseFunctionsException catch (e) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _loadError = e.message ?? e.code;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _loadError = e.toString();
      });
    }
  }

  List<String> _collectPlatforms() {
    final out = <String>[..._selectedPlatforms];
    final custom = _otherPlatformCtrl.text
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

  Future<void> _submit() async {
    if (_submitting) return;
    final l10n = AppLocalizations.of(context)!;
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      await LoginDialog.show(context);
      if (mounted && FirebaseAuth.instance.currentUser != null) {
        await _loadStatus();
      }
      return;
    }

    final books = _booksCtrl.text.trim();
    final socials = FoundingAuthorService.parseSocialLinks(_socialsCtrl.text);
    final platforms = _collectPlatforms();
    final printUrl = _printUrlCtrl.text.trim();
    final note = _noteCtrl.text.trim();

    if (books.length < 3) {
      _showSnack(l10n.foundingAuthorValidationBooks);
      return;
    }
    if (socials.isEmpty) {
      _showSnack(l10n.foundingAuthorValidationSocials);
      return;
    }
    if (platforms.isEmpty) {
      _showSnack(l10n.foundingAuthorValidationPlatforms);
      return;
    }
    if (printUrl.isNotEmpty && !FoundingAuthorService.isValidHttpUrl(printUrl)) {
      _showSnack(l10n.foundingAuthorValidationUrl);
      return;
    }

    setState(() => _submitting = true);
    try {
      final result = await FoundingAuthorService.instance.submitApplication(
        previousBooks: books,
        socialLinks: socials,
        publishedPlatforms: platforms,
        printBookSalesUrl: printUrl,
        authorNote: note,
        appliedFrom: 'drawer',
      );
      if (!mounted) return;
      if (result.success) {
        HapticFeedback.mediumImpact();
        _showSnack(l10n.foundingAuthorSubmittedSuccess, isError: false);
        await _loadStatus(silent: true);
      } else if (result.error == 'SLOTS_FULL') {
        _showSnack(l10n.foundingAuthorSlotsFullTitle);
        await _loadStatus(silent: true);
      } else if (result.error == 'ALREADY_PENDING') {
        _showSnack(l10n.foundingAuthorStatusPendingTitle, isError: false);
        await _loadStatus(silent: true);
      } else {
        _showSnack(l10n.unknownError);
      }
    } on FirebaseFunctionsException catch (e) {
      if (mounted) {
        _showSnack(
          e.message?.trim().isNotEmpty == true ? e.message! : l10n.error(e.code),
        );
      }
    } catch (e) {
      if (mounted) {
        _showSnack(l10n.error(e.toString()));
      }
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  InputDecoration _fieldDecoration({
    required FolioTokens t,
    required String label,
    required String hint,
    required IconData icon,
  }) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      alignLabelWithHint: true,
      labelStyle: FolioTypography.body(fontSize: 13, color: t.inkSecondary),
      hintStyle: FolioTypography.body(fontSize: 12.5, color: t.inkMuted),
      prefixIcon: Padding(
        padding: const EdgeInsets.only(bottom: 2),
        child: Icon(icon, size: 19, color: _codexOrange),
      ),
      filled: true,
      fillColor: t.surfaceElevated,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
        borderSide: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
        borderSide: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
        borderSide: const BorderSide(color: _codexOrange, width: 1.5),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    return Scaffold(
      backgroundColor: t.bgCanvas,
      appBar: AppBar(
        backgroundColor: t.bgCanvas,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leadingWidth: 58,
        leading: Padding(
          padding: const EdgeInsets.only(left: 14, top: 8, bottom: 8),
          child: FolioIconButton(
            icon: Icons.arrow_back_rounded,
            size: 40,
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
        title: Row(
          children: [
            Flexible(
              child: FolioMonoBadge(
                label: folioUpper(context, l10n.foundingAuthorMenuTitle),
                icon: Icons.workspace_premium_rounded,
                backgroundColor: _midnightCharcoal,
                textColor: const Color(0xFFFDE68A),
                borderColor: _goldAccent.withValues(alpha: 0.55),
                fontSize: 11.5,
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              ),
            ),
          ],
        ),
      ),
      body: RefreshIndicator(
        color: _codexOrange,
        onRefresh: () => _loadStatus(),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(
                parent: BouncingScrollPhysics(),
              ),
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 36),
              children: [
                _buildHeroCard(context, l10n),
                const SizedBox(height: 14),
                _buildBenefitCards(l10n, t),
                const SizedBox(height: 18),
                if (_loading)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 32),
                    child: Center(
                      child: CircularProgressIndicator(color: t.signalCoral),
                    ),
                  )
                else if (_loadError != null)
                  _buildErrorRetryCard(l10n, t)
                else
                  _buildStatusOrFormSection(context, l10n, t),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeroCard(BuildContext context, AppLocalizations l10n) {
    final int maxSlots = _status.maxSlots > 0 ? _status.maxSlots : 100;
    final int approved = _status.approvedCount.clamp(0, maxSlots);
    final int remaining = _status.remainingSlots.clamp(0, maxSlots);
    final double ratio = (approved / maxSlots).clamp(0.0, 1.0);

    return Container(
      decoration: BoxDecoration(
        color: _midnightCharcoal,
        borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
        border: Border.all(
          color: _codexOrange.withValues(alpha: 0.48),
          width: 1.2,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned(
            right: -36,
            top: -36,
            child: Container(
              width: 148,
              height: 148,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: _codexOrange.withValues(alpha: 0.22),
                  width: 18,
                ),
              ),
            ),
          ),
          Positioned(
            left: -28,
            bottom: -36,
            child: Container(
              width: 112,
              height: 112,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _goldAccent.withValues(alpha: 0.08),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [_goldAccent, _codexOrange],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(
                        Icons.workspace_premium_rounded,
                        color: _midnightCharcoal,
                        size: 26,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: _codexOrange.withValues(alpha: 0.16),
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(
                            color: _codexOrange.withValues(alpha: 0.45),
                          ),
                        ),
                        child: Text(
                          l10n.foundingAuthorHeroEyebrow,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: FolioTypography.mono(
                            color: const Color(0xFFFDE68A),
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.9,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  l10n.foundingAuthorHeroTitle,
                  style: FolioTypography.display(
                    color: _warmIvory,
                    fontSize: 23,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.4,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.foundingAuthorHeroDesc,
                  style: FolioTypography.body(
                    color: _warmIvory.withValues(alpha: 0.78),
                    fontSize: 13,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.12),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              l10n.foundingAuthorSlotsLeft(
                                '$remaining',
                                '$maxSlots',
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: FolioTypography.mono(
                                color: remaining > 0
                                    ? const Color(0xFFFDE68A)
                                    : const Color(0xFFF05252),
                                fontSize: 11.5,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            l10n.foundingAuthorSlotsFilled(
                              '$approved',
                              '$maxSlots',
                            ),
                            style: FolioTypography.mono(
                              color: _warmIvory.withValues(alpha: 0.72),
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(99),
                        child: LinearProgressIndicator(
                          value: ratio,
                          minHeight: 8,
                          backgroundColor: Colors.white.withValues(alpha: 0.12),
                          valueColor: const AlwaysStoppedAnimation<Color>(
                            _codexOrange,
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
      ),
    );
  }

  String _platformStoreText(String raw) {
    if (kIsWeb) return raw;
    final isApple = defaultTargetPlatform == TargetPlatform.iOS ||
        defaultTargetPlatform == TargetPlatform.macOS;
    return raw.replaceAll(
      RegExp(r'Apple\s*/\s*Google', caseSensitive: false),
      isApple ? 'Apple App Store' : 'Google Play',
    );
  }

  Widget _buildBenefitCards(AppLocalizations l10n, FolioTokens t) {
    final benefits = [
      (
        Icons.savings_rounded,
        _codexOrange,
        l10n.foundingAuthorBenefitZeroFee,
        _platformStoreText(l10n.foundingAuthorBenefitZeroFeeDesc),
      ),
      (
        Icons.block_rounded,
        t.petrolTeal,
        l10n.foundingAuthorBenefitAdFree,
        l10n.foundingAuthorBenefitAdFreeDesc,
      ),
      (
        Icons.workspace_premium_rounded,
        _goldAccent,
        l10n.foundingAuthorBenefitBadge,
        l10n.foundingAuthorBenefitBadgeDesc,
      ),
    ];

    return Column(
      children: benefits.map((b) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: FolioBentoCard(
            padding: const EdgeInsets.all(14),
            borderRadius: FolioMetrics.midRadius,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: b.$2.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(11),
                    border: Border.all(
                      color: b.$2.withValues(alpha: 0.35),
                    ),
                  ),
                  child: Icon(b.$1, color: b.$2, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        b.$3,
                        style: FolioTypography.display(
                          color: t.inkPrimary,
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        b.$4,
                        style: FolioTypography.body(
                          color: t.inkSecondary,
                          fontSize: 12.5,
                          height: 1.45,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildErrorRetryCard(AppLocalizations l10n, FolioTokens t) {
    return FolioBentoCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Icon(Icons.cloud_off_rounded, size: 36, color: t.inkMuted),
          const SizedBox(height: 10),
          Text(
            l10n.errorLoadingContent,
            textAlign: TextAlign.center,
            style: FolioTypography.body(color: t.inkSecondary),
          ),
          const SizedBox(height: 14),
          FolioTactileButton(
            label: l10n.retry,
            leadingIcon: Icons.refresh_rounded,
            height: 44,
            onPressed: () => _loadStatus(),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusOrFormSection(
    BuildContext context,
    AppLocalizations l10n,
    FolioTokens t,
  ) {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      return FolioBentoCard(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(Icons.lock_outline_rounded, color: t.signalCoral, size: 22),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    l10n.loginRequired,
                    style: FolioTypography.display(
                      color: t.inkPrimary,
                      fontSize: 17,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              l10n.loginNeededSubtitle,
              style: FolioTypography.body(
                color: t.inkSecondary,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 16),
            FolioTactileButton(
              label: l10n.login,
              leadingIcon: Icons.login_rounded,
              expanded: true,
              height: 48,
              onPressed: () async {
                await LoginDialog.show(context);
                if (mounted && FirebaseAuth.instance.currentUser != null) {
                  await _loadStatus();
                }
              },
            ),
          ],
        ),
      );
    }

    // 1. Approved Verified Founding Author Certificate
    if (_status.isFoundingAuthor) {
      final numStr = '${_status.foundingAuthorNumber ?? _status.application?.foundingNumber ?? 1}';
      return Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: _midnightCharcoal,
          borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
          border: Border.all(
            color: _goldAccent.withValues(alpha: 0.72),
            width: 1.5,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [_goldAccent, _codexOrange],
                    ),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(
                    Icons.verified_rounded,
                    color: _midnightCharcoal,
                    size: 26,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      FolioMonoBadge(
                        label: l10n.foundingAuthorBadgeNum(numStr),
                        backgroundColor: _goldAccent.withValues(alpha: 0.18),
                        textColor: const Color(0xFFFDE68A),
                        borderColor: _goldAccent.withValues(alpha: 0.55),
                        fontSize: 10.5,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        l10n.foundingAuthorStatusApprovedTitle,
                        style: FolioTypography.display(
                          color: _warmIvory,
                          fontSize: 19,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              l10n.foundingAuthorStatusApprovedDesc(numStr),
              style: FolioTypography.body(
                color: _warmIvory.withValues(alpha: 0.84),
                fontSize: 13.5,
                height: 1.5,
              ),
            ),
          ],
        ),
      );
    }

    // 2. Pending Editorial Review
    final appStatus = _status.application?.status ?? _status.foundingAuthorStatus;
    if (appStatus == 'pending') {
      final app = _status.application;
      return FolioBentoCard(
        padding: const EdgeInsets.all(18),
        borderColor: _goldAccent.withValues(alpha: 0.5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: _goldAccent.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.hourglass_top_rounded,
                    color: _goldAccent,
                    size: 21,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      FolioMonoBadge(
                        label: folioUpper(context, l10n.webStatusPending),
                        backgroundColor: _goldAccent.withValues(alpha: 0.14),
                        textColor: _goldAccent,
                        borderColor: _goldAccent.withValues(alpha: 0.4),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        l10n.foundingAuthorStatusPendingTitle,
                        style: FolioTypography.display(
                          color: t.inkPrimary,
                          fontSize: 17,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              l10n.foundingAuthorStatusPendingDesc,
              style: FolioTypography.body(
                color: t.inkSecondary,
                fontSize: 13,
                height: 1.48,
              ),
            ),
            if (app != null) ...[
              const SizedBox(height: 14),
              Divider(color: t.borderSubtle, height: 1),
              const SizedBox(height: 12),
              _buildSubmittedSummaryRow(
                t,
                l10n.foundingAuthorFieldBooksLabel,
                app.previousBooks,
              ),
              if (app.publishedPlatforms.isNotEmpty) ...[
                const SizedBox(height: 10),
                Text(
                  l10n.foundingAuthorFieldPlatformsLabel,
                  style: FolioTypography.mono(
                    color: t.inkMuted,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: app.publishedPlatforms
                      .map((p) => FolioMonoBadge(
                            label: p,
                            backgroundColor: t.surfaceElevated,
                            textColor: t.inkPrimary,
                          ))
                      .toList(),
                ),
              ],
              if (app.socialLinks.isNotEmpty) ...[
                const SizedBox(height: 10),
                _buildSubmittedSummaryRow(
                  t,
                  l10n.foundingAuthorFieldSocialsLabel,
                  app.socialLinks.join('\n'),
                ),
              ],
              if (app.printBookSalesUrl.isNotEmpty) ...[
                const SizedBox(height: 10),
                _buildSubmittedSummaryRow(
                  t,
                  l10n.foundingAuthorFieldPrintUrlLabel,
                  app.printBookSalesUrl,
                ),
              ],
              if (app.authorNote.isNotEmpty) ...[
                const SizedBox(height: 10),
                _buildSubmittedSummaryRow(
                  t,
                  l10n.foundingAuthorFieldNoteLabel,
                  app.authorNote,
                ),
              ],
            ],
          ],
        ),
      );
    }

    // 3. Slots Full (not approved)
    if (_status.remainingSlots <= 0 || !_status.isOpen) {
      return FolioBentoCard(
        padding: const EdgeInsets.all(20),
        borderColor: t.borderSubtle,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.lock_clock_rounded, color: t.inkMuted, size: 24),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    l10n.foundingAuthorSlotsFullTitle,
                    style: FolioTypography.display(
                      color: t.inkPrimary,
                      fontSize: 17,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              l10n.foundingAuthorSlotsFullDesc,
              style: FolioTypography.body(color: t.inkSecondary, fontSize: 13.5),
            ),
          ],
        ),
      );
    }

    // 4. Rejected banner (optional) + Editable Application Form
    final bool isRejected = appStatus == 'rejected' || appStatus == 'revoked';
    final String rejectionReason = _status.application?.rejectionReason ?? '';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (isRejected) ...[
          FolioBentoCard(
            padding: const EdgeInsets.all(16),
            backgroundColor: t.statusDanger.withValues(alpha: 0.08),
            borderColor: t.statusDanger.withValues(alpha: 0.4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.info_outline_rounded,
                        color: t.statusDanger, size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        l10n.foundingAuthorStatusRejectedTitle,
                        style: FolioTypography.display(
                          color: t.statusDanger,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  l10n.foundingAuthorStatusRejectedDesc,
                  style: FolioTypography.body(
                    color: t.inkSecondary,
                    fontSize: 12.5,
                  ),
                ),
                if (rejectionReason.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: t.surfaceCard,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: t.statusDanger.withValues(alpha: 0.3),
                      ),
                    ),
                    child: Text(
                      rejectionReason,
                      style: FolioTypography.body(
                        color: t.inkPrimary,
                        fontSize: 12.5,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 14),
        ],
        FolioBentoCard(
          padding: const EdgeInsets.all(18),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _booksCtrl,
                  minLines: 2,
                  maxLines: 5,
                  maxLength: 2000,
                  buildCounter: (_,
                          {required currentLength,
                          required isFocused,
                          maxLength}) =>
                      null,
                  style: FolioTypography.body(color: t.inkPrimary),
                  decoration: _fieldDecoration(
                    t: t,
                    label: l10n.foundingAuthorFieldBooksLabel,
                    hint: l10n.foundingAuthorFieldBooksHint,
                    icon: Icons.menu_book_rounded,
                  ),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _socialsCtrl,
                  minLines: 2,
                  maxLines: 4,
                  maxLength: 1000,
                  buildCounter: (_,
                          {required currentLength,
                          required isFocused,
                          maxLength}) =>
                      null,
                  style: FolioTypography.body(color: t.inkPrimary),
                  decoration: _fieldDecoration(
                    t: t,
                    label: l10n.foundingAuthorFieldSocialsLabel,
                    hint: l10n.foundingAuthorFieldSocialsHint,
                    icon: Icons.alternate_email_rounded,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  l10n.foundingAuthorFieldPlatformsLabel,
                  style: FolioTypography.body(
                    color: t.inkSecondary,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    ...FoundingAuthorService.publishingPlatformChoices
                        .map((platform) {
                      final selected = _selectedPlatforms.contains(platform);
                      return FilterChip(
                        selected: selected,
                        showCheckmark: false,
                        label: Text(
                          platform,
                          style: FolioTypography.body(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: selected ? Colors.white : t.inkPrimary,
                          ),
                        ),
                        selectedColor: _codexOrange,
                        backgroundColor: t.surfaceElevated,
                        side: BorderSide(
                          color: selected ? _codexOrange : t.borderSubtle,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        onSelected: (val) {
                          HapticFeedback.selectionClick();
                          setState(() {
                            if (val) {
                              _selectedPlatforms.add(platform);
                            } else {
                              _selectedPlatforms.remove(platform);
                            }
                          });
                        },
                      );
                    }),
                    FilterChip(
                      selected: _otherPlatformSelected,
                      showCheckmark: false,
                      label: Text(
                        l10n.other,
                        style: FolioTypography.body(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color:
                              _otherPlatformSelected ? Colors.white : t.inkPrimary,
                        ),
                      ),
                      selectedColor: _codexOrange,
                      backgroundColor: t.surfaceElevated,
                      side: BorderSide(
                        color:
                            _otherPlatformSelected ? _codexOrange : t.borderSubtle,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      onSelected: (val) {
                        HapticFeedback.selectionClick();
                        setState(() => _otherPlatformSelected = val);
                      },
                    ),
                  ],
                ),
                if (_otherPlatformSelected ||
                    _otherPlatformCtrl.text.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: _otherPlatformCtrl,
                    maxLength: 160,
                    buildCounter: (_,
                            {required currentLength,
                            required isFocused,
                            maxLength}) =>
                        null,
                    style: FolioTypography.body(color: t.inkPrimary),
                    decoration: _fieldDecoration(
                      t: t,
                      label: l10n.other,
                      hint: l10n.foundingAuthorFieldPlatformsOtherHint,
                      icon: Icons.public_rounded,
                    ),
                  ),
                ],
                const SizedBox(height: 14),
                TextFormField(
                  controller: _printUrlCtrl,
                  keyboardType: TextInputType.url,
                  maxLength: 500,
                  buildCounter: (_,
                          {required currentLength,
                          required isFocused,
                          maxLength}) =>
                      null,
                  style: FolioTypography.body(color: t.inkPrimary),
                  decoration: _fieldDecoration(
                    t: t,
                    label: l10n.foundingAuthorFieldPrintUrlLabel,
                    hint: l10n.foundingAuthorFieldPrintUrlHint,
                    icon: Icons.shopping_bag_outlined,
                  ),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _noteCtrl,
                  minLines: 2,
                  maxLines: 4,
                  maxLength: 1000,
                  buildCounter: (_,
                          {required currentLength,
                          required isFocused,
                          maxLength}) =>
                      null,
                  style: FolioTypography.body(color: t.inkPrimary),
                  decoration: _fieldDecoration(
                    t: t,
                    label: l10n.foundingAuthorFieldNoteLabel,
                    hint: l10n.foundingAuthorFieldNoteHint,
                    icon: Icons.edit_note_rounded,
                  ),
                ),
                const SizedBox(height: 20),
                FolioTactileButton(
                  label: isRejected
                      ? l10n.foundingAuthorReapplyBtn
                      : l10n.foundingAuthorSubmitBtn,
                  leadingIcon: Icons.workspace_premium_rounded,
                  trailingArrow: true,
                  expanded: true,
                  height: 52,
                  phase: _submitting
                      ? FolioButtonPhase.loading
                      : FolioButtonPhase.idle,
                  onPressed: _submitting ? null : _submit,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSubmittedSummaryRow(FolioTokens t, String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: FolioTypography.mono(
            color: t.inkMuted,
            fontSize: 10,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          value,
          style: FolioTypography.body(
            color: t.inkPrimary,
            fontSize: 13,
            height: 1.4,
          ),
        ),
      ],
    );
  }
}
