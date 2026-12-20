import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart'
    show kIsWeb, defaultTargetPlatform, TargetPlatform;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

import '../services/economy_config_service.dart';
import '../services/wallet_service.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/skeleton/skeleton_loaders.dart';
import 'coin_store_screen.dart';

class WalletScreen extends StatefulWidget {
  const WalletScreen({super.key});

  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> {
  static const Color _midnightCharcoal = Color(0xFF0E1017);
  static const Color _codexOrange = Color(0xFFF97316);
  static const Color _goldAccent = Color(0xFFF59E0B);
  static const Color _warmIvory = Color(0xFFFAF7F2);

  EconomyConfig _economy = EconomyConfigService.current;
  StreamSubscription<EconomyConfig>? _economySub;
  final Map<String, String> _supporterNameCache = {};
  bool? _currencyOverrideIsTL;
  String _txFilter = 'all'; // all | sales | subs | tips | payouts

  bool get _isTL {
    if (_currencyOverrideIsTL != null) return _currencyOverrideIsTL!;
    final loc = WidgetsBinding.instance.platformDispatcher.locale;
    return loc.languageCode == 'tr' || loc.countryCode == 'TR';
  }

  double get _usdRate => _economy.effectiveUsdToTlRate; // 42.0
  double get _minWithdrawLimit =>
      _isTL ? _economy.minWithdrawTL : _economy.minWithdrawUSD;

  @override
  void initState() {
    super.initState();
    _loadEconomy();
    _economySub = EconomyConfigService.stream().listen((cfg) {
      if (mounted) setState(() => _economy = cfg);
    });
  }

  @override
  void dispose() {
    _economySub?.cancel();
    super.dispose();
  }

  Future<void> _loadEconomy() async {
    final cfg = await EconomyConfigService.load();
    if (mounted) setState(() => _economy = cfg);
  }

  double _toDisplayAmount(double amountTL) =>
      _isTL ? amountTL : (amountTL / _usdRate);

  String _formatMoney(double amountTL, {int decimals = 2}) {
    final val = _toDisplayAmount(amountTL);
    return _formatDisplayValue(val, decimals: decimals);
  }

  String _formatDisplayValue(double displayVal, {int decimals = 2}) {
    final fixed = displayVal.toStringAsFixed(decimals);
    return _isTL ? '$fixed ₺' : '\$$fixed';
  }

  bool _isValidTurkishIban(String raw) {
    final clean = raw.replaceAll(RegExp(r'\s+'), '').toUpperCase();
    if (!RegExp(r'^TR\d{24}$').hasMatch(clean)) return false;
    final rearranged = clean.substring(4) + clean.substring(0, 4);
    int remainder = 0;
    for (int i = 0; i < rearranged.length; i++) {
      final code = rearranged.codeUnitAt(i);
      final chunk = (code >= 65 && code <= 90)
          ? (code - 55).toString()
          : rearranged[i];
      for (int j = 0; j < chunk.length; j++) {
        remainder = (remainder * 10 + int.parse(chunk[j])) % 97;
      }
    }
    return remainder == 1;
  }

  Future<String> _resolveSupporterName(
    String? rawName,
    String? readerId,
    String fallbackName,
  ) async {
    final clean = (rawName ?? '').trim();
    if (clean.isNotEmpty &&
        clean.toLowerCase() != 'null' &&
        clean != 'Okur' &&
        clean != 'Okuyucu' &&
        clean != 'Reader') {
      return clean;
    }
    final uid = (readerId ?? '').trim();
    if (uid.isEmpty) return fallbackName;
    if (_supporterNameCache.containsKey(uid)) {
      return _supporterNameCache[uid]!;
    }
    try {
      final snap =
          await FirebaseFirestore.instance.collection('users').doc(uid).get();
      final uData = snap.data();
      final resolved =
          (uData?['name'] ?? uData?['username'] ?? '').toString().trim();
      final finalName = resolved.isNotEmpty ? resolved : fallbackName;
      _supporterNameCache[uid] = finalName;
      return finalName;
    } catch (_) {
      return fallbackName;
    }
  }

  Future<void> _createWallet(String uid, String email, String? name) async {
    await WalletService.createWallet(uid, email, name);
    if (mounted) setState(() {});
  }

  String _formatDate(BuildContext context, Timestamp? ts) {
    if (ts == null) return '';
    final dt = ts.toDate();
    final month =
        DateFormat.MMM(Localizations.localeOf(context).toString()).format(dt);
    final hh = dt.hour.toString().padLeft(2, '0');
    final mm = dt.minute.toString().padLeft(2, '0');
    return '${dt.day} $month $hh:$mm';
  }

  double _computeLegacyUnescrowedPendingTL(
    List<QueryDocumentSnapshot> requestDocs,
  ) {
    double sum = 0.0;
    for (final doc in requestDocs) {
      final d = doc.data() as Map<String, dynamic>? ?? {};
      if (d['status'] != 'pending' || d['escrowLocked'] == true) continue;
      final amt = (d['amount'] as num?)?.toDouble() ?? 0.0;
      final cur = (d['currency'] ?? 'TL').toString().toUpperCase();
      final isReqTL = cur == 'TL' || cur == 'TRY' || cur == '₺';
      sum += isReqTL ? amt : amt * _usdRate;
    }
    return (sum * 100).roundToDouble() / 100;
  }

  // ═══════════════════════════════════════════════════════════
  //  REQUEST PAYOUT MODAL SHEET (v3)
  // ═══════════════════════════════════════════════════════════
  void _showWithdrawalModal(
    BuildContext context,
    double availableTL,
    String uid,
  ) {
    final nameController = TextEditingController();
    final paymentController = TextEditingController();
    final amountController = TextEditingController();
    bool isLoading = false;

    final double minLimit = _minWithdrawLimit;
    final double maxDisplay = _toDisplayAmount(availableTL);
    final String currencyCode = _isTL ? 'TL' : 'USD';
    final String sym = _isTL ? '₺' : '\$';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            final l10n = AppLocalizations.of(ctx)!;
            final t = ctx.folio;
            final ibanText = paymentController.text.trim();
            final bool ibanChecked = _isTL && ibanText.isNotEmpty;
            final bool ibanValid = ibanChecked && _isValidTurkishIban(ibanText);

            final quickPcts = [
              (0.25, '25%'),
              (0.50, '50%'),
              (0.75, '75%'),
              (1.00, l10n.walletV3QuickPctAll),
            ];

            return Container(
              decoration: BoxDecoration(
                color: t.surfaceCard,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(FolioMetrics.outerRadius + 4),
                ),
                border: Border.all(
                  color: t.borderSubtle,
                  width: FolioMetrics.hairline,
                ),
              ),
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom + 24,
                left: 20,
                right: 20,
                top: 14,
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: t.borderSubtle,
                          borderRadius: BorderRadius.circular(100),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: _midnightCharcoal,
                            borderRadius:
                                BorderRadius.circular(FolioMetrics.midRadius),
                            border: Border.all(
                              color: _codexOrange.withValues(alpha: 0.55),
                            ),
                          ),
                          child: const Icon(
                            Icons.account_balance_wallet_rounded,
                            color: _codexOrange,
                            size: 21,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.walletV3WithdrawCta,
                                style: FolioTypography.display(
                                  fontSize: 19,
                                  fontWeight: FontWeight.w800,
                                  color: t.inkPrimary,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                l10n.withdrawableAmountCurrency(
                                  maxDisplay.toStringAsFixed(2),
                                  sym,
                                ),
                                style: FolioTypography.mono(
                                  fontSize: 11.5,
                                  color: t.inkSecondary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                        FolioMonoBadge(
                          label: _isTL ? 'TRY ₺' : 'USD \$',
                          backgroundColor: _codexOrange.withValues(alpha: 0.14),
                          textColor: _codexOrange,
                          borderColor: _codexOrange.withValues(alpha: 0.4),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Quick Percentage Chips: 25% / 50% / 75% / Max
                    Row(
                      children: quickPcts.map((p) {
                        final targetVal =
                            ((maxDisplay * p.$1) * 100).floorToDouble() / 100;
                        final parsed = double.tryParse(
                              amountController.text
                                  .trim()
                                  .replaceAll(',', '.'),
                            ) ??
                            -1;
                        final selected =
                            (parsed - targetVal).abs() < 0.01 && targetVal > 0;
                        return Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(
                              right: p == quickPcts.last ? 0 : 6,
                            ),
                            child: GestureDetector(
                              onTap: () {
                                HapticFeedback.selectionClick();
                                setModalState(() {
                                  amountController.text =
                                      targetVal.toStringAsFixed(2);
                                });
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 9, horizontal: 4),
                                decoration: BoxDecoration(
                                  color: selected
                                      ? _midnightCharcoal
                                      : t.surfaceElevated,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: selected
                                        ? _codexOrange
                                        : t.borderSubtle,
                                  ),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  p.$2,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: FolioTypography.mono(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w800,
                                    color: selected
                                        ? _codexOrange
                                        : t.inkPrimary,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 16),

                    // Full Name
                    TextField(
                      controller: nameController,
                      textCapitalization: TextCapitalization.words,
                      style: FolioTypography.body(
                          color: t.inkPrimary, fontSize: 14),
                      decoration: _modalInputDecoration(
                        t: t,
                        label: l10n.fullName,
                        icon: Icons.person_outline_rounded,
                      ),
                    ),
                    const SizedBox(height: 12),

                    // IBAN (TR live formatter + checksum) or Global Wise/PayPal/SWIFT
                    TextField(
                      controller: paymentController,
                      inputFormatters: _isTL
                          ? [
                              _TurkishIbanInputFormatter(),
                            ]
                          : null,
                      onChanged: (_) => setModalState(() {}),
                      style: _isTL
                          ? FolioTypography.mono(
                              color: t.inkPrimary,
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                            )
                          : FolioTypography.body(
                              color: t.inkPrimary, fontSize: 13.5),
                      decoration: _modalInputDecoration(
                        t: t,
                        label: _isTL ? l10n.iban : l10n.paymentMethodInfo,
                        hint: _isTL
                            ? 'TR00 0000 0000 0000 0000 0000 00'
                            : l10n.walletV3GlobalMethodHint,
                        icon: _isTL
                            ? Icons.account_balance_rounded
                            : Icons.public_rounded,
                        borderColor: ibanChecked
                            ? (ibanValid ? t.statusSuccess : t.statusDanger)
                            : null,
                        suffix: ibanChecked
                            ? Icon(
                                ibanValid
                                    ? Icons.check_circle_rounded
                                    : Icons.error_outline_rounded,
                                size: 19,
                                color: ibanValid
                                    ? t.statusSuccess
                                    : t.statusDanger,
                              )
                            : null,
                      ),
                    ),
                    if (ibanChecked && !ibanValid) ...[
                      const SizedBox(height: 5),
                      Text(
                        l10n.walletInvalidTrIban,
                        style: FolioTypography.body(
                          color: t.statusDanger,
                          fontSize: 11.5,
                        ),
                      ),
                    ],
                    const SizedBox(height: 12),

                    // Amount Input
                    TextField(
                      controller: amountController,
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true),
                      onChanged: (_) => setModalState(() {}),
                      style: FolioTypography.mono(
                        color: t.inkPrimary,
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                      decoration: _modalInputDecoration(
                        t: t,
                        label: '${l10n.amount} ($sym)',
                        hint:
                            '${minLimit.toStringAsFixed(0)} – ${maxDisplay.toStringAsFixed(2)}',
                        icon: _isTL
                            ? Icons.currency_lira_rounded
                            : Icons.attach_money_rounded,
                      ),
                    ),
                    const SizedBox(height: 18),

                    // Submit Button
                    FolioTactileButton(
                      label: l10n.submitRequest,
                      leadingIcon: Icons.send_rounded,
                      expanded: true,
                      height: 52,
                      phase: isLoading
                          ? FolioButtonPhase.loading
                          : FolioButtonPhase.idle,
                      onPressed: isLoading
                          ? null
                          : () async {
                              final fullName = nameController.text.trim();
                              final paymentInfo = paymentController.text.trim();
                              final double reqAmount = double.tryParse(
                                    amountController.text
                                        .trim()
                                        .replaceAll(',', '.'),
                                  ) ??
                                  0;

                              final authUser =
                                  FirebaseAuth.instance.currentUser;
                              final usesPassword = authUser?.providerData.any(
                                      (p) => p.providerId == 'password') ??
                                  false;
                              if (usesPassword &&
                                  authUser?.emailVerified != true) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(l10n.webVerifyEmail),
                                    backgroundColor: t.statusDanger,
                                  ),
                                );
                                return;
                              }

                              if (fullName.isEmpty || paymentInfo.isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text(l10n.fillAllFields)),
                                );
                                return;
                              }

                              if (_isTL && !_isValidTurkishIban(paymentInfo)) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(l10n.walletInvalidTrIban),
                                    backgroundColor: t.statusDanger,
                                  ),
                                );
                                return;
                              }

                              if (reqAmount < minLimit) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      '${l10n.minWithdrawLimit}: ${_formatDisplayValue(minLimit, decimals: 0)}',
                                    ),
                                  ),
                                );
                                return;
                              }

                              if (reqAmount > maxDisplay + 0.01) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(l10n.insufficientBalance),
                                    backgroundColor: t.statusDanger,
                                  ),
                                );
                                return;
                              }

                              final messenger = ScaffoldMessenger.of(context);
                              setModalState(() => isLoading = true);
                              try {
                                final resData =
                                    await WalletService.submitWithdrawalRequest(
                                  uid: uid,
                                  fullName: fullName,
                                  paymentInfo: _isTL
                                      ? paymentInfo
                                          .replaceAll(RegExp(r'\s+'), '')
                                          .toUpperCase()
                                      : paymentInfo,
                                  amount: reqAmount,
                                  currency: currencyCode,
                                );
                                if (resData['success'] != true) {
                                  throw Exception(l10n.insufficientBalance);
                                }
                                if (ctx.mounted) Navigator.pop(ctx);
                                if (!mounted) return;
                                HapticFeedback.mediumImpact();
                                messenger.showSnackBar(
                                  SnackBar(
                                    content: Text(l10n.requestReceived),
                                    backgroundColor: t.statusSuccess,
                                  ),
                                );
                              } on FirebaseFunctionsException catch (e) {
                                if (ctx.mounted) {
                                  setModalState(() => isLoading = false);
                                }
                                if (mounted) {
                                  messenger.showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        e.message?.trim().isNotEmpty == true
                                            ? e.message!
                                            : l10n.error(e.code),
                                      ),
                                      backgroundColor: t.statusDanger,
                                    ),
                                  );
                                }
                              } catch (e) {
                                if (ctx.mounted) {
                                  setModalState(() => isLoading = false);
                                }
                                if (mounted) {
                                  messenger.showSnackBar(
                                    SnackBar(
                                      content: Text(l10n.error(e.toString())),
                                      backgroundColor: t.statusDanger,
                                    ),
                                  );
                                }
                              }
                            },
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    ).whenComplete(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        nameController.dispose();
        paymentController.dispose();
        amountController.dispose();
      });
    });
  }

  InputDecoration _modalInputDecoration({
    required FolioTokens t,
    required String label,
    String? hint,
    required IconData icon,
    Color? borderColor,
    Widget? suffix,
  }) {
    final effectiveBorder = borderColor ?? t.borderSubtle;
    return InputDecoration(
      labelText: label,
      hintText: hint,
      labelStyle: FolioTypography.body(color: t.inkMuted, fontSize: 13),
      hintStyle: FolioTypography.body(color: t.inkMuted, fontSize: 12),
      prefixIcon: Icon(icon, size: 19, color: _codexOrange),
      suffixIcon: suffix,
      filled: true,
      fillColor: t.surfaceElevated,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
        borderSide:
            BorderSide(color: effectiveBorder, width: FolioMetrics.hairline),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
        borderSide:
            BorderSide(color: effectiveBorder, width: FolioMetrics.hairline),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
        borderSide: BorderSide(
          color: borderColor ?? _codexOrange,
          width: 1.5,
        ),
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════
  //  MAIN BUILD
  // ═══════════════════════════════════════════════════════════
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      return Scaffold(
        backgroundColor: t.bgCanvas,
        appBar: AppBar(
          backgroundColor: t.bgCanvas,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          title: Text(
            l10n.walletV3Title,
            style: FolioTypography.display(color: t.inkPrimary, fontSize: 20),
          ),
        ),
        body: Center(
          child: Text(
            l10n.pleaseLogin,
            style: FolioTypography.body(color: t.inkSecondary),
          ),
        ),
      );
    }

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
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.walletV3Eyebrow,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: FolioTypography.mono(
                color: t.signalCoral,
                fontSize: 9.5,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.9,
              ),
            ),
            Text(
              l10n.walletV3Title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: FolioTypography.display(
                color: t.inkPrimary,
                fontSize: 19,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .snapshots(),
        builder: (context, userSnap) {
          if (!userSnap.hasData) {
            return const SingleChildScrollView(child: WalletSkeleton());
          }
          final data = userSnap.data!.data() as Map<String, dynamic>?;
          if (data == null) {
            return Center(
              child: FolioTactileButton(
                label: l10n.activateWallet,
                leadingIcon: Icons.account_balance_wallet_outlined,
                onPressed: () =>
                    _createWallet(user.uid, user.email ?? '', user.displayName),
              ),
            );
          }

          return StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance
                .collection('withdrawal_requests')
                .where('userId', isEqualTo: user.uid)
                .orderBy('requestedAt', descending: true)
                .limit(25)
                .snapshots(),
            builder: (context, reqSnap) {
              final reqDocs = reqSnap.data?.docs ?? const [];
              final stats = (data['stats'] as Map<String, dynamic>?) ?? {};

              final bool isFoundingAuthor = data['isFoundingAuthor'] == true;
              final int? foundingNum =
                  (data['foundingAuthorNumber'] as num?)?.toInt();

              final int paidCoins = (data['codexCoins'] as num?)?.toInt() ?? 0;
              final int bonusCoins = (data['bonusCoins'] as num?)?.toInt() ?? 0;

              // Exact v3 backend math
              final double legacyNetTL = _economy.computeLegacyNetTL(stats);
              final double totalNetTL =
                  _economy.computeAuthorTotalNetTL(stats);
              final double withdrawnTL =
                  ((stats['withdrawnTL'] as num?)?.toDouble() ?? 0.0)
                      .clamp(0.0, double.infinity);
              final double storedPendingTL =
                  ((stats['pendingWithdrawalTL'] as num?)?.toDouble() ?? 0.0)
                      .clamp(0.0, double.infinity);
              final double legacyUnescrowedTL =
                  _computeLegacyUnescrowedPendingTL(reqDocs);
              final double effectivePendingTL =
                  ((storedPendingTL + legacyUnescrowedTL) * 100)
                          .roundToDouble() /
                      100;
              final double availableTL =
                  ((totalNetTL - withdrawnTL - effectivePendingTL) * 100)
                          .roundToDouble() /
                      100;
              final double safeAvailableTL =
                  availableTL > 0 ? availableTL : 0.0;

              final double v3FeeSavedTL =
                  ((stats['v3PlatformFeeSavedTL'] as num?)?.toDouble() ?? 0.0)
                      .clamp(0.0, double.infinity);
              final double v3SalesNetTL =
                  ((stats['v3SalesNetTL'] as num?)?.toDouble() ?? 0.0)
                      .clamp(0.0, double.infinity);
              final double v3SubsNetTL =
                  ((stats['v3SubsNetTL'] as num?)?.toDouble() ?? 0.0)
                      .clamp(0.0, double.infinity);
              final double v3TipsNetTL =
                  ((stats['v3TipsNetTL'] as num?)?.toDouble() ?? 0.0)
                      .clamp(0.0, double.infinity);
              final double v3CoAuthorNetTL =
                  ((stats['v3CoAuthorNetTL'] as num?)?.toDouble() ?? 0.0)
                      .clamp(0.0, double.infinity);
              final double v3TrNetTL =
                  ((stats['v3TrNetTL'] as num?)?.toDouble() ?? 0.0)
                      .clamp(0.0, double.infinity);
              final double v3UsdNetTL =
                  ((stats['v3UsdNetTL'] as num?)?.toDouble() ?? 0.0)
                      .clamp(0.0, double.infinity);

              final double availableDisplay = _toDisplayAmount(safeAvailableTL);
              final bool canWithdraw = availableDisplay >= _minWithdrawLimit;

              return Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 680),
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 40),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // 1. Nocturnal #0E1017 Vault Hero Card
                        _buildVaultHeroCard(
                          context: context,
                          l10n: l10n,
                          isFoundingAuthor: isFoundingAuthor,
                          foundingNum: foundingNum,
                          availableTL: safeAvailableTL,
                          canWithdraw: canWithdraw,
                          feeSavedTL: v3FeeSavedTL,
                          uid: user.uid,
                        ),
                        const SizedBox(height: 14),

                        // 2. 4-Card Bento Summary Grid (2x2)
                        _buildSummaryBentoGrid(
                          context: context,
                          l10n: l10n,
                          t: t,
                          totalNetTL: totalNetTL,
                          pendingTL: effectivePendingTL,
                          withdrawnTL: withdrawnTL,
                          paidCoins: paidCoins,
                          bonusCoins: bonusCoins,
                        ),
                        const SizedBox(height: 14),

                        // 3. Transparent Unit Economics Card
                        _buildUnitEconomicsCard(
                          l10n: l10n,
                          t: t,
                          isFoundingAuthor: isFoundingAuthor,
                        ),
                        const SizedBox(height: 14),

                        // 4. Lifetime Revenue Breakdown + Origin Mix
                        _buildRevenueBreakdownCard(
                          l10n: l10n,
                          t: t,
                          salesTL: v3SalesNetTL,
                          subsTL: v3SubsNetTL,
                          tipsTL: v3TipsNetTL,
                          coAuthorTL: v3CoAuthorNetTL,
                          legacyTL: legacyNetTL,
                          trNetTL: v3TrNetTL,
                          usdNetTL: v3UsdNetTL,
                        ),

                        // 5. Payout Requests Timeline
                        if (reqDocs.isNotEmpty) ...[
                          const SizedBox(height: 20),
                          _buildPayoutRequestsTimeline(
                            context: context,
                            l10n: l10n,
                            t: t,
                            docs: reqDocs,
                          ),
                        ],

                        const SizedBox(height: 20),

                        // 6. Filtered Transaction Ledger
                        _buildLedgerSection(
                          context: context,
                          l10n: l10n,
                          t: t,
                          uid: user.uid,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════
  //  1. NOCTURNAL VAULT HERO CARD (#0E1017)
  // ═══════════════════════════════════════════════════════════
  Widget _buildVaultHeroCard({
    required BuildContext context,
    required AppLocalizations l10n,
    required bool isFoundingAuthor,
    required int? foundingNum,
    required double availableTL,
    required bool canWithdraw,
    required double feeSavedTL,
    required String uid,
  }) {
    final double availableDisplay = _toDisplayAmount(availableTL);
    final double targetDisplay = _minWithdrawLimit;
    final double progress =
        (availableDisplay / (targetDisplay <= 0 ? 1.0 : targetDisplay))
            .clamp(0.0, 1.0);
    final int progressPct = (progress * 100).round();
    final String targetStr = _formatDisplayValue(targetDisplay, decimals: 0);

    final String rateLabel = isFoundingAuthor
        ? l10n.walletV3FoundingRatePill('${foundingNum ?? 1}')
        : l10n.walletV3StandardRatePill;

    return Container(
      decoration: BoxDecoration(
        color: _midnightCharcoal,
        borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
        border: Border.all(
          color: (isFoundingAuthor ? _goldAccent : _codexOrange)
              .withValues(alpha: 0.45),
          width: 1.2,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned(
            right: -34,
            top: -34,
            child: Container(
              width: 146,
              height: 146,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: (isFoundingAuthor ? _goldAccent : _codexOrange)
                      .withValues(alpha: 0.22),
                  width: 18,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Row: Founding/Standard Share Seal + TRY/USD Toggle
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 9, vertical: 5),
                        decoration: BoxDecoration(
                          color: (isFoundingAuthor ? _goldAccent : _codexOrange)
                              .withValues(alpha: 0.16),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color:
                                (isFoundingAuthor ? _goldAccent : _codexOrange)
                                    .withValues(alpha: 0.5),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              isFoundingAuthor
                                  ? Icons.workspace_premium_rounded
                                  : Icons.verified_outlined,
                              size: 13.5,
                              color: isFoundingAuthor
                                  ? _goldAccent
                                  : _codexOrange,
                            ),
                            const SizedBox(width: 5),
                            Flexible(
                              child: Text(
                                rateLabel,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: FolioTypography.mono(
                                  color: isFoundingAuthor
                                      ? const Color(0xFFFDE68A)
                                      : const Color(0xFFFFB07C),
                                  fontSize: 9.5,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 0.3,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    _buildCurrencyToggle(),
                  ],
                ),
                const SizedBox(height: 18),

                // Withdrawable Label
                Text(
                  l10n.walletV3WithdrawableLabel,
                  style: FolioTypography.mono(
                    color: _warmIvory.withValues(alpha: 0.62),
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.1,
                  ),
                ),
                const SizedBox(height: 4),

                // Hero Balance (scale-safe on 360dp)
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    _formatDisplayValue(availableDisplay),
                    style: FolioTypography.display(
                      color: _warmIvory,
                      fontSize: 36,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -0.9,
                    ),
                  ),
                ),
                const SizedBox(height: 14),

                // Min Payout Progress Bar (250 ₺ / $25)
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        l10n.walletV3MinThresholdProgress(targetStr),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: FolioTypography.mono(
                          color: _warmIvory.withValues(alpha: 0.72),
                          fontSize: 10.5,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      canWithdraw
                          ? l10n.walletV3ReadyToWithdraw
                          : '$progressPct%',
                      style: FolioTypography.mono(
                        color: canWithdraw
                            ? const Color(0xFF34C77B)
                            : _codexOrange,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 7),
                ClipRRect(
                  borderRadius: BorderRadius.circular(99),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 7,
                    backgroundColor: Colors.white.withValues(alpha: 0.12),
                    valueColor: AlwaysStoppedAnimation<Color>(
                      canWithdraw ? const Color(0xFF34C77B) : _codexOrange,
                    ),
                  ),
                ),

                // Founding Author Cumulative Platform Fee Saved Banner
                if (isFoundingAuthor && feeSavedTL > 0) ...[
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 10),
                    decoration: BoxDecoration(
                      color: _goldAccent.withValues(alpha: 0.14),
                      borderRadius:
                          BorderRadius.circular(FolioMetrics.midRadius),
                      border: Border.all(
                        color: _goldAccent.withValues(alpha: 0.45),
                      ),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.auto_awesome_rounded,
                          size: 16,
                          color: _goldAccent,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            l10n.walletV3FeeSavedBanner(
                              _formatMoney(feeSavedTL),
                            ),
                            style: FolioTypography.body(
                              color: const Color(0xFFFDE68A),
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              height: 1.35,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],

                const SizedBox(height: 16),

                // Request Payout CTA
                FolioTactileButton(
                  label: canWithdraw
                      ? l10n.walletV3WithdrawCta
                      : l10n.walletV3MinThresholdProgress(targetStr),
                  leadingIcon: canWithdraw
                      ? Icons.send_rounded
                      : Icons.lock_clock_rounded,
                  expanded: true,
                  height: 50,
                  variant: canWithdraw
                      ? FolioButtonVariant.primaryCoral
                      : FolioButtonVariant.tonalSurface,
                  onPressed: canWithdraw
                      ? () => _showWithdrawalModal(context, availableTL, uid)
                      : null,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCurrencyToggle() {
    return Container(
      padding: const EdgeInsets.all(2.5),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.16),
          width: FolioMetrics.hairline,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _currencyChip('TRY ₺', true),
          _currencyChip('USD \$', false),
        ],
      ),
    );
  }

  Widget _currencyChip(String label, bool selectTL) {
    final active = _isTL == selectTL;
    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();
        setState(() => _currencyOverrideIsTL = selectTL);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4.5),
        decoration: BoxDecoration(
          color: active ? _codexOrange : Colors.transparent,
          borderRadius: BorderRadius.circular(7.5),
        ),
        child: Text(
          label,
          style: FolioTypography.mono(
            fontSize: 9.5,
            fontWeight: FontWeight.w800,
            color: active ? Colors.white : _warmIvory.withValues(alpha: 0.68),
          ),
        ),
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════
  //  2. 4-CARD BENTO SUMMARY GRID (2×2)
  // ═══════════════════════════════════════════════════════════
  Widget _buildSummaryBentoGrid({
    required BuildContext context,
    required AppLocalizations l10n,
    required FolioTokens t,
    required double totalNetTL,
    required double pendingTL,
    required double withdrawnTL,
    required int paidCoins,
    required int bonusCoins,
  }) {
    final int totalSpendable = paidCoins + bonusCoins;
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _buildStatCard(
                t: t,
                icon: Icons.trending_up_rounded,
                accent: t.statusSuccess,
                label: l10n.walletV3StatLifetimeNet,
                value: _formatMoney(totalNetTL),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _buildStatCard(
                t: t,
                icon: Icons.hourglass_bottom_rounded,
                accent: _goldAccent,
                label: l10n.walletV3StatPendingEscrow,
                value: _formatMoney(pendingTL),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: _buildStatCard(
                t: t,
                icon: Icons.check_circle_outline_rounded,
                accent: t.petrolTeal,
                label: l10n.walletV3StatPaidOut,
                value: _formatMoney(withdrawnTL),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _buildStatCard(
                t: t,
                icon: Icons.diamond_rounded,
                accent: _codexOrange,
                label: l10n.walletV3StatReaderCoins,
                value: '$totalSpendable',
                subline: l10n.walletV3PaidBonusSplit(
                  '$paidCoins',
                  '$bonusCoins',
                ),
                trailingIcon: Icons.add_circle_outline_rounded,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const CoinStoreScreen()),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required FolioTokens t,
    required IconData icon,
    required Color accent,
    required String label,
    required String value,
    String? subline,
    IconData? trailingIcon,
    VoidCallback? onTap,
  }) {
    return FolioBentoCard(
      onTap: onTap,
      padding: const EdgeInsets.all(14),
      borderRadius: FolioMetrics.midRadius,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, size: 16, color: accent),
              ),
              const Spacer(),
              if (trailingIcon != null)
                Icon(trailingIcon, size: 17, color: accent),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: FolioTypography.body(
              color: t.inkMuted,
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 3),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              value,
              style: FolioTypography.mono(
                color: t.inkPrimary,
                fontSize: 17,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          if (subline != null && subline.isNotEmpty) ...[
            const SizedBox(height: 3),
            Text(
              subline,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: FolioTypography.mono(
                color: accent,
                fontSize: 9.5,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ],
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════
  //  3. TRANSPARENT UNIT ECONOMICS CARD
  // ═══════════════════════════════════════════════════════════
  Widget _buildUnitEconomicsCard({
    required AppLocalizations l10n,
    required FolioTokens t,
    required bool isFoundingAuthor,
  }) {
    return FolioBentoCard(
      padding: const EdgeInsets.all(16),
      borderRadius: FolioMetrics.outerRadius,
      borderColor: isFoundingAuthor
          ? _goldAccent.withValues(alpha: 0.45)
          : t.borderSubtle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: _codexOrange.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.shield_outlined,
                  size: 18,
                  color: _codexOrange,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  l10n.walletV3UnitEconomicsTitle,
                  style: FolioTypography.display(
                    color: t.inkPrimary,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildUnitRow(
            t: t,
            tag: 'TR',
            accent: _codexOrange,
            text: l10n.walletV3UnitEconomicsTr,
          ),
          const SizedBox(height: 8),
          _buildUnitRow(
            t: t,
            tag: 'USD',
            accent: t.petrolTeal,
            text: l10n.walletV3UnitEconomicsUsd,
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isFoundingAuthor
                  ? _goldAccent.withValues(alpha: 0.10)
                  : t.surfaceElevated,
              borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
              border: Border.all(
                color: isFoundingAuthor
                    ? _goldAccent.withValues(alpha: 0.4)
                    : t.borderSubtle,
              ),
            ),
            child: Text(
              _platformStoreCopy(
                isFoundingAuthor
                    ? l10n.walletV3UnitEconomicsFoundingNote
                    : l10n.walletV3UnitEconomicsStandardNote,
              ),
              style: FolioTypography.body(
                color: t.inkSecondary,
                fontSize: 12.2,
                height: 1.48,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _platformStoreCopy(String raw) {
    if (kIsWeb) return raw;
    final isApple = defaultTargetPlatform == TargetPlatform.iOS ||
        defaultTargetPlatform == TargetPlatform.macOS;
    return raw.replaceAll(
      RegExp(r'Apple\s*/\s*Google', caseSensitive: false),
      isApple ? 'Apple App Store' : 'Google Play',
    );
  }

  Widget _buildUnitRow({
    required FolioTokens t,
    required String tag,
    required Color accent,
    required String text,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
      decoration: BoxDecoration(
        color: t.surfaceElevated,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: t.borderSubtle, width: FolioMetrics.hairline),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FolioMonoBadge(
            label: tag,
            backgroundColor: accent.withValues(alpha: 0.14),
            textColor: accent,
            borderColor: accent.withValues(alpha: 0.35),
            fontSize: 9.5,
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          ),
          const SizedBox(width: 9),
          Expanded(
            child: Text(
              text,
              style: FolioTypography.body(
                color: t.inkPrimary,
                fontSize: 12.2,
                fontWeight: FontWeight.w600,
                height: 1.38,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════
  //  4. LIFETIME REVENUE BREAKDOWN + READER ORIGIN MIX
  // ═══════════════════════════════════════════════════════════
  Widget _buildRevenueBreakdownCard({
    required AppLocalizations l10n,
    required FolioTokens t,
    required double salesTL,
    required double subsTL,
    required double tipsTL,
    required double coAuthorTL,
    required double legacyTL,
    required double trNetTL,
    required double usdNetTL,
  }) {
    final segments = [
      (l10n.walletV3CatSales, salesTL, _codexOrange),
      (l10n.walletV3CatSubs, subsTL, t.petrolTeal),
      (l10n.walletV3CatTips, tipsTL, _goldAccent),
      (l10n.walletV3CatCoAuthor, coAuthorTL, const Color(0xFF6366F1)),
      (l10n.walletV3CatLegacy, legacyTL, const Color(0xFF64748B)),
    ];
    final double total =
        segments.fold<double>(0.0, (acc, item) => acc + item.$2);
    final activeSegments = segments.where((s) => s.$2 > 0.005).toList();

    return FolioBentoCard(
      padding: const EdgeInsets.all(16),
      borderRadius: FolioMetrics.outerRadius,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.walletV3RevenueBreakdownTitle,
            style: FolioTypography.display(
              color: t.inkPrimary,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(99),
            child: SizedBox(
              height: 10,
              child: total <= 0
                  ? Container(color: t.surfaceElevated)
                  : Row(
                      children: activeSegments.map((s) {
                        final flex = (s.$2 * 100).round().clamp(1, 1000000);
                        return Expanded(
                          flex: flex,
                          child: Container(color: s.$3),
                        );
                      }).toList(),
                    ),
            ),
          ),
          const SizedBox(height: 14),
          ...segments.where((s) => s.$2 > 0.005 || total <= 0).map((s) {
            final pct = total > 0 ? ((s.$2 / total) * 100).round() : 0;
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: s.$3,
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      s.$1,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: FolioTypography.body(
                        color: t.inkSecondary,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '${_formatMoney(s.$2)} · $pct%',
                    style: FolioTypography.mono(
                      color: t.inkPrimary,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            );
          }),
          if (trNetTL > 0 || usdNetTL > 0) ...[
            const SizedBox(height: 6),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
              decoration: BoxDecoration(
                color: t.surfaceElevated,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: t.borderSubtle),
              ),
              child: Row(
                children: [
                  Icon(Icons.public_rounded, size: 15, color: t.petrolTeal),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      l10n.walletV3OriginMix(
                        _formatMoney(trNetTL),
                        _formatMoney(usdNetTL),
                      ),
                      style: FolioTypography.mono(
                        color: t.inkPrimary,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════
  //  5. PAYOUT REQUESTS TIMELINE
  // ═══════════════════════════════════════════════════════════
  Widget _buildPayoutRequestsTimeline({
    required BuildContext context,
    required AppLocalizations l10n,
    required FolioTokens t,
    required List<QueryDocumentSnapshot> docs,
  }) {
    final sorted = List<QueryDocumentSnapshot>.from(docs)
      ..sort((a, b) {
        final ta = ((a.data() as Map)['requestedAt'] as Timestamp?)
                ?.millisecondsSinceEpoch ??
            0;
        final tb = ((b.data() as Map)['requestedAt'] as Timestamp?)
                ?.millisecondsSinceEpoch ??
            0;
        return tb.compareTo(ta);
      });

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FolioSectionHeader(
          title: l10n.walletV3PayoutRequestsTitle,
          padding: const EdgeInsets.only(bottom: 10),
        ),
        ...sorted.map((docSnap) {
          final w = docSnap.data() as Map<String, dynamic>;
          final status = (w['status'] ?? 'pending').toString();
          final amt = (w['amount'] as num?)?.toDouble() ?? 0.0;
          final cur = (w['currency'] ?? 'TL').toString();
          final rawIban = (w['paymentInfo'] ?? w['iban'] ?? '').toString();
          final maskedIban = rawIban.length > 10
              ? '${rawIban.substring(0, 6)}••••${rawIban.substring(rawIban.length - 4)}'
              : rawIban;
          final transferRef = (w['transferRef'] ?? '').toString().trim();
          final rejectReason =
              (w['rejectionReason'] ?? w['adminNote'] ?? '').toString().trim();
          final dateStr = _formatDate(context, w['requestedAt'] as Timestamp?);

          final Color badgeColor = status == 'paid'
              ? t.statusSuccess
              : (status == 'rejected' || status == 'cancelled')
                  ? t.statusDanger
                  : _goldAccent;
          final String statusLabel = status == 'paid'
              ? l10n.webStatusPaid
              : status == 'rejected'
                  ? l10n.webStatusRejected
                  : status == 'cancelled'
                      ? l10n.cancel
                      : l10n.webStatusPending;

          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: FolioBentoCard(
              padding: const EdgeInsets.all(14),
              borderRadius: FolioMetrics.midRadius,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${amt.toStringAsFixed(2)} $cur',
                              style: FolioTypography.mono(
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                                color: t.inkPrimary,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              [
                                if (maskedIban.isNotEmpty) maskedIban,
                                if (dateStr.isNotEmpty) dateStr,
                              ].join(' · '),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: FolioTypography.mono(
                                fontSize: 10.5,
                                color: t.inkMuted,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      FolioMonoBadge(
                        label: folioUpper(context, statusLabel),
                        backgroundColor: badgeColor.withValues(alpha: 0.14),
                        textColor: badgeColor,
                        borderColor: badgeColor.withValues(alpha: 0.4),
                        fontSize: 9.5,
                      ),
                    ],
                  ),
                  if (transferRef.isNotEmpty) ...[
                    const SizedBox(height: 7),
                    Text(
                      l10n.walletV3TransferRefLabel(transferRef),
                      style: FolioTypography.mono(
                        fontSize: 11,
                        color: t.statusSuccess,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                  if (status == 'rejected' && rejectReason.isNotEmpty) ...[
                    const SizedBox(height: 7),
                    Text(
                      rejectReason,
                      style: FolioTypography.body(
                        fontSize: 12,
                        color: t.statusDanger,
                      ),
                    ),
                  ],
                  if (status == 'pending') ...[
                    const SizedBox(height: 8),
                    Align(
                      alignment: Alignment.centerRight,
                      child: OutlinedButton.icon(
                        onPressed: () =>
                            _confirmCancelRequest(context, docSnap.id, l10n, t),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: t.statusDanger,
                          side: BorderSide(
                            color: t.statusDanger.withValues(alpha: 0.45),
                          ),
                          visualDensity: VisualDensity.compact,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 6),
                        ),
                        icon: const Icon(Icons.close_rounded, size: 15),
                        label: Text(
                          l10n.walletV3CancelRequest,
                          style: FolioTypography.body(
                            color: t.statusDanger,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        }),
      ],
    );
  }

  Future<void> _confirmCancelRequest(
    BuildContext context,
    String requestId,
    AppLocalizations l10n,
    FolioTokens t,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dCtx) => AlertDialog(
        backgroundColor: t.surfaceCard,
        title: Text(
          l10n.walletV3CancelRequest,
          style: FolioTypography.display(fontSize: 17, color: t.inkPrimary),
        ),
        content: Text(
          l10n.deleteConfirmation,
          style: FolioTypography.body(fontSize: 13.5, color: t.inkSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dCtx, false),
            child: Text(l10n.no),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dCtx, true),
            child: Text(
              l10n.yes,
              style: TextStyle(color: t.statusDanger),
            ),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    try {
      await WalletService.cancelWithdrawalRequest(requestId);
      if (mounted) {
        messenger.showSnackBar(
          SnackBar(
            content: Text(l10n.success),
            backgroundColor: t.statusSuccess,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        messenger.showSnackBar(
          SnackBar(
            content: Text(l10n.error(e.toString())),
            backgroundColor: t.statusDanger,
          ),
        );
      }
    }
  }

  // ═══════════════════════════════════════════════════════════
  //  6. FILTERED TRANSACTION LEDGER (v3)
  // ═══════════════════════════════════════════════════════════
  Widget _buildLedgerSection({
    required BuildContext context,
    required AppLocalizations l10n,
    required FolioTokens t,
    required String uid,
  }) {
    final filters = [
      ('all', l10n.walletV3FilterAll),
      ('sales', l10n.walletV3FilterSales),
      ('subs', l10n.walletV3FilterSubs),
      ('tips', l10n.walletV3FilterTips),
      ('payouts', l10n.walletV3FilterPayouts),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FolioSectionHeader(
          title: l10n.walletV3LedgerTitle,
          padding: const EdgeInsets.only(bottom: 10),
        ),
        SizedBox(
          height: 36,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: filters.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (_, idx) {
              final f = filters[idx];
              final selected = _txFilter == f.$1;
              return GestureDetector(
                onTap: () {
                  HapticFeedback.selectionClick();
                  setState(() => _txFilter = f.$1);
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 160),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 13, vertical: 7),
                  decoration: BoxDecoration(
                    color: selected ? _midnightCharcoal : t.surfaceCard,
                    borderRadius:
                        BorderRadius.circular(FolioMetrics.capsuleRadius),
                    border: Border.all(
                      color: selected ? _codexOrange : t.borderSubtle,
                      width: selected ? 1.2 : FolioMetrics.hairline,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    f.$2,
                    style: FolioTypography.mono(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                      color: selected ? _warmIvory : t.inkSecondary,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        StreamBuilder<QuerySnapshot>(
          stream: FirebaseFirestore.instance
              .collection('transactions')
              .where('authorId', isEqualTo: uid)
              .orderBy('timestamp', descending: true)
              .limit(40)
              .snapshots(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const SizedBox(
                height: 80,
                child: Center(child: CircularProgressIndicator()),
              );
            }
            final allDocs = snapshot.data!.docs;
            final filtered = allDocs.where((doc) {
              if (_txFilter == 'all') return true;
              final txType =
                  ((doc.data() as Map<String, dynamic>)['type'] ?? '')
                      .toString();
              if (_txFilter == 'payouts') return txType == 'withdrawal_paid';
              if (_txFilter == 'subs') return txType.contains('subscription');
              if (_txFilter == 'tips') {
                return txType == 'tip' || txType == 'patronage';
              }
              return txType != 'withdrawal_paid' &&
                  !txType.contains('subscription') &&
                  txType != 'tip' &&
                  txType != 'patronage';
            }).toList();

            if (filtered.isEmpty) {
              return FolioBentoCard(
                padding: const EdgeInsets.all(24),
                child: Center(
                  child: Text(
                    l10n.walletV3EmptyLedger,
                    textAlign: TextAlign.center,
                    style: FolioTypography.body(
                      color: t.inkMuted,
                      fontSize: 13,
                    ),
                  ),
                ),
              );
            }

            return Column(
              children: filtered.map((doc) {
                final tx = doc.data() as Map<String, dynamic>;
                return _buildLedgerTile(context, l10n, t, tx);
              }).toList(),
            );
          },
        ),
      ],
    );
  }

  Widget _buildLedgerTile(
    BuildContext context,
    AppLocalizations l10n,
    FolioTokens t,
    Map<String, dynamic> tx,
  ) {
    final txType = (tx['type'] ?? '').toString();
    final bool isWithdrawal = txType == 'withdrawal_paid';
    final bool isSub = txType.contains('subscription');
    final bool isTip = txType == 'tip' || txType == 'patronage';
    final bool isCoAuthor = txType == 'co_author_share';
    final bool isPurchase =
        txType == 'purchase' || txType == 'full_purchase' || txType == 'gift_chapter';

    final int? duration = (tx['durationMonths'] as num?)?.toInt();
    final int coinsSpent = (tx['amount'] as num?)?.toInt() ?? 0;
    final String coinOrigin = (tx['coinOrigin'] ?? '').toString().toLowerCase();

    // Locked v3 net earnings (fallback cleanly to pre-v3 legacy math if `earnedNetTL` absent)
    double netTL;
    if (isWithdrawal) {
      netTL = (tx['amountTL'] as num?)?.toDouble() ??
          ((tx['amount'] as num?)?.toDouble() ?? 0.0);
    } else if (tx['earnedNetTL'] is num) {
      netTL = (tx['earnedNetTL'] as num).toDouble();
    } else {
      final double earnedUnit =
          ((tx['netAmount'] ?? tx['amount'] ?? 0) as num).toDouble();
      final double legacyRate =
          (tx['payoutRateTL'] as num?)?.toDouble() ?? _economy.legacyCoinNetTL;
      netTL = (isSub && tx['netAmount'] == null)
          ? earnedUnit * 0.70
          : earnedUnit * legacyRate;
    }

    final bool txIsFounding = tx['isFoundingAuthor'] == true;
    final int? feePctRaw = (tx['platformFeePct'] as num?)?.toInt();
    final double feeTL = (tx['platformFeeTL'] as num?)?.toDouble() ?? 0.0;
    final bool isZeroCodexFee =
        !isWithdrawal && (txIsFounding || (feePctRaw != null && feePctRaw == 0));

    final timestamp = (tx['timestamp'] ?? tx['createdAt']) as Timestamp?;
    final dateStr = _formatDate(context, timestamp);

    final Color accent = isWithdrawal
        ? Colors.blueAccent
        : isSub
            ? t.petrolTeal
            : isTip
                ? _goldAccent
                : isCoAuthor
                    ? const Color(0xFF6366F1)
                    : _codexOrange;

    final IconData icon = isWithdrawal
        ? Icons.account_balance_rounded
        : isSub
            ? Icons.auto_awesome_rounded
            : isTip
                ? Icons.card_giftcard_rounded
                : isCoAuthor
                    ? Icons.group_work_rounded
                    : Icons.menu_book_rounded;

    (String, Color)? originBadge;
    if (!isWithdrawal && coinOrigin.isNotEmpty && coinOrigin != 'none') {
      switch (coinOrigin) {
        case 'tr':
          originBadge = (l10n.walletV3OriginTr, _codexOrange);
          break;
        case 'usd':
          originBadge = (l10n.walletV3OriginUsd, t.petrolTeal);
          break;
        case 'bonus':
          originBadge = (l10n.walletV3OriginBonus, _goldAccent);
          break;
        case 'mixed':
          originBadge = (l10n.walletV3OriginMixed, const Color(0xFF6366F1));
          break;
      }
    }

    final String amountText = isWithdrawal
        ? '-${((tx['amount'] as num?)?.toDouble() ?? netTL).toStringAsFixed(2)} ${tx['currency'] ?? (_isTL ? 'TL' : 'USD')}'
        : '+${_formatMoney(netTL)}';

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: FolioBentoCard(
        padding: const EdgeInsets.all(13),
        borderRadius: FolioMetrics.midRadius,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: accent.withValues(alpha: 0.13),
                borderRadius: BorderRadius.circular(11),
                border: Border.all(
                  color: accent.withValues(alpha: 0.28),
                  width: FolioMetrics.hairline,
                ),
              ),
              child: Icon(icon, color: accent, size: 19),
            ),
            const SizedBox(width: 11),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (isWithdrawal)
                    Text(
                      (tx['transferRef'] ?? tx['storyTitle'] ?? l10n.webStatusPaid)
                              .toString()
                              .trim()
                              .isNotEmpty
                          ? '${l10n.webStatusPaid} · ${(tx['transferRef'] ?? tx['storyTitle'])}'
                          : l10n.webStatusPaid,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: FolioTypography.display(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        color: t.inkPrimary,
                      ),
                    )
                  else
                    FutureBuilder<String>(
                      future: _resolveSupporterName(
                        tx['readerName']?.toString(),
                        (tx['readerId'] ?? tx['userId'])?.toString(),
                        l10n.birOkur,
                      ),
                      builder: (context, nameSnap) {
                        final supporter = nameSnap.data ??
                            ((tx['readerName']?.toString().trim().isNotEmpty ??
                                    false)
                                ? tx['readerName'].toString().trim()
                                : l10n.birOkur);
                        final storyTitle =
                            (tx['storyTitle'] ?? '').toString().trim();
                        final labelText = isSub
                            ? '$supporter · ${duration ?? 1} ${l10n.months} ${l10n.subscriptionActive}'
                            : isCoAuthor
                                ? '$supporter · ${storyTitle.isNotEmpty ? storyTitle : l10n.walletV3CatCoAuthor}'
                                : isPurchase
                                    ? '$supporter · ${storyTitle.isNotEmpty ? storyTitle : l10n.walletV3CatSales}'
                                    : txType == 'patronage'
                                        ? l10n.walletAngelPatronLine(
                                            supporter,
                                            storyTitle,
                                          )
                                        : '$supporter · ${l10n.tipSent}';
                        return Text(
                          labelText,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: FolioTypography.display(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                            color: t.inkPrimary,
                          ),
                        );
                      },
                    ),
                  const SizedBox(height: 5),
                  Wrap(
                    spacing: 6,
                    runSpacing: 4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      if (!isWithdrawal && coinsSpent > 0)
                        FolioMonoBadge(
                          label: '$coinsSpent ${l10n.codexCoin}',
                          backgroundColor: t.surfaceElevated,
                          textColor: t.inkSecondary,
                          borderColor: t.borderSubtle,
                          fontSize: 9,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                        ),
                      if (originBadge != null)
                        FolioMonoBadge(
                          label: originBadge.$1,
                          backgroundColor:
                              originBadge.$2.withValues(alpha: 0.12),
                          textColor: originBadge.$2,
                          borderColor: originBadge.$2.withValues(alpha: 0.35),
                          fontSize: 9,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                        ),
                      if (isZeroCodexFee)
                        FolioMonoBadge(
                          label: l10n.walletV3PlatformFeeZero,
                          backgroundColor:
                              _goldAccent.withValues(alpha: 0.14),
                          textColor: _goldAccent,
                          borderColor: _goldAccent.withValues(alpha: 0.4),
                          fontSize: 9,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                        ),
                    ],
                  ),
                  if (!isWithdrawal && !isZeroCodexFee && feeTL > 0) ...[
                    const SizedBox(height: 4),
                    Text(
                      l10n.walletV3PlatformFeeLine(
                        '${feePctRaw ?? 30}',
                        _formatMoney(feeTL),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: FolioTypography.mono(
                        fontSize: 9.5,
                        color: t.inkMuted,
                      ),
                    ),
                  ],
                  if (dateStr.isNotEmpty) ...[
                    const SizedBox(height: 3),
                    Text(
                      dateStr,
                      style: FolioTypography.mono(
                        fontSize: 10,
                        color: t.inkMuted,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  amountText,
                  style: FolioTypography.mono(
                    fontWeight: FontWeight.w800,
                    fontSize: 13.5,
                    color: isWithdrawal ? Colors.blueAccent : t.statusSuccess,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Formats Turkish IBAN input live as `TRXX XXXX XXXX XXXX XXXX XXXX XX` (26 chars max).
class _TurkishIbanInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final cleaned = newValue.text
        .toUpperCase()
        .replaceAll(RegExp(r'[^A-Z0-9]'), '');
    final clamped = cleaned.length > 26 ? cleaned.substring(0, 26) : cleaned;
    final buf = StringBuffer();
    for (int i = 0; i < clamped.length; i++) {
      if (i > 0 && i % 4 == 0) buf.write(' ');
      buf.write(clamped[i]);
    }
    final formatted = buf.toString();
    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}
