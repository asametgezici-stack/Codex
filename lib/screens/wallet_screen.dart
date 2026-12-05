import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:intl/intl.dart';
import '../services/currency_service.dart';
import '../services/wallet_service.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/skeleton/skeleton_loaders.dart';

class WalletScreen extends StatefulWidget {
  const WalletScreen({super.key});

  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> {
  final double coinToTLRate = 3.0; // 1 Coin = 3 TL
  final double coinToUSDRate = 0.20; // 1 Coin = 0.20 USD
  double usdRate = 34.0;

  final double giftTax = 0.20; // %20 Kesinti
  final double subTax = 0.30; // %30 Kesinti

  final double minWithdrawTL = 200.0;
  final double minWithdrawUSD = 25.0;
  final Map<String, String> _supporterNameCache = {};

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
  ) async {
    final clean = (rawName ?? '').trim();
    if (clean.isNotEmpty &&
        clean.toLowerCase() != 'null' &&
        clean != 'Okur' &&
        clean != 'Okuyucu') {
      return clean;
    }
    final uid = (readerId ?? '').trim();
    if (uid.isEmpty) return 'Bir Okur';
    if (_supporterNameCache.containsKey(uid)) {
      return _supporterNameCache[uid]!;
    }
    try {
      final snap = await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .get();
      final uData = snap.data();
      final resolved = (uData?['name'] ?? uData?['username'] ?? '')
          .toString()
          .trim();
      final finalName = resolved.isNotEmpty ? resolved : 'Bir Okur';
      _supporterNameCache[uid] = finalName;
      return finalName;
    } catch (_) {
      return 'Bir Okur';
    }
  }

  bool get isLocalUser =>
      WidgetsBinding.instance.platformDispatcher.locale.countryCode == 'TR';
  String get currencySym => isLocalUser ? "₺" : "\$";

  @override
  void initState() {
    super.initState();
    _fetchUsdRate();
  }

  Future<void> _fetchUsdRate() async {
    double rate = await CurrencyService.getUsdRate();
    if (mounted) setState(() => usdRate = rate);
  }

  double _convertToLocale(double amountInTL) {
    if (isLocalUser) return amountInTL;
    return amountInTL / usdRate;
  }

  Future<void> _createWallet(String uid, String email, String? name) async {
    await WalletService.createWallet(uid, email, name);
    if (mounted) setState(() {});
  }

  void _showWithdrawalModal(
    BuildContext context,
    double maxAmountTL,
    String uid,
  ) {
    final nameController = TextEditingController();
    final ibanController = TextEditingController();
    final amountController = TextEditingController();
    bool isLoading = false;

    final double currentLimit = isLocalUser ? minWithdrawTL : minWithdrawUSD;
    final double maxWithdrawDisplay = _convertToLocale(maxAmountTL);

    final presets = isLocalUser
        ? [250.0, 500.0, 1000.0]
        : [25.0, 50.0, 100.0];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            final l10n = AppLocalizations.of(ctx)!;
            final t = ctx.folio;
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
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Drag Handle
                  Center(
                    child: Container(
                      width: 38,
                      height: 4,
                      decoration: BoxDecoration(
                        color: t.borderSubtle,
                        borderRadius: BorderRadius.circular(100),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: t.signalCoral.withValues(alpha: 0.12),
                          borderRadius:
                              BorderRadius.circular(FolioMetrics.midRadius),
                          border: Border.all(
                            color: t.signalCoral.withValues(alpha: 0.28),
                            width: FolioMetrics.hairline,
                          ),
                        ),
                        child: Icon(
                          Icons.account_balance_wallet_rounded,
                          color: t.signalCoral,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.withdrawalRequest,
                              style: FolioTypography.display(
                                fontSize: 19,
                                fontWeight: FontWeight.w800,
                                color: t.inkPrimary,
                              ),
                            ),
                            Text(
                              "${l10n.withdrawableAmount}: ${maxWithdrawDisplay.toStringAsFixed(2)} $currencySym",
                              style: FolioTypography.mono(
                                fontSize: 11.5,
                                color: t.inkSecondary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),

                  // Quick Preset Chips
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    child: Row(
                      children: [
                        ...presets.map((val) {
                          final isSelected =
                              double.tryParse(amountController.text) == val;
                          return Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: ChoiceChip(
                              showCheckmark: false,
                              label: Text(
                                "${val.toInt()} $currencySym",
                                style: FolioTypography.mono(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 11.5,
                                  color: isSelected
                                      ? t.contrastInk
                                      : t.inkSecondary,
                                ),
                              ),
                              selected: isSelected,
                              selectedColor: t.contrastBlock,
                              backgroundColor: t.surfaceElevated,
                              side: BorderSide(
                                color: isSelected
                                    ? t.contrastBlock
                                    : t.borderSubtle,
                                width: FolioMetrics.hairline,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                  FolioMetrics.innerRadius + 2,
                                ),
                              ),
                              onSelected: (_) {
                                setModalState(() {
                                  amountController.text = val.toString();
                                });
                              },
                            ),
                          );
                        }),
                        ChoiceChip(
                          showCheckmark: false,
                          label: Text(
                            "${maxWithdrawDisplay.toStringAsFixed(0)} $currencySym (MAX)",
                            style: FolioTypography.mono(
                              fontWeight: FontWeight.w700,
                              fontSize: 11.5,
                              color: t.signalCoral,
                            ),
                          ),
                          selected: false,
                          backgroundColor:
                              t.signalCoral.withValues(alpha: 0.1),
                          side: BorderSide(
                            color: t.signalCoral.withValues(alpha: 0.3),
                            width: FolioMetrics.hairline,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              FolioMetrics.innerRadius + 2,
                            ),
                          ),
                          onSelected: (_) {
                            setModalState(() {
                              amountController.text =
                                  maxWithdrawDisplay.toStringAsFixed(2);
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Full Name Field
                  TextField(
                    controller: nameController,
                    style: FolioTypography.body(
                      color: t.inkPrimary,
                      fontSize: 14,
                    ),
                    decoration: InputDecoration(
                      labelText: l10n.fullName,
                      labelStyle: FolioTypography.body(
                        color: t.inkMuted,
                        fontSize: 13,
                      ),
                      prefixIcon: Icon(
                        Icons.person_rounded,
                        size: 20,
                        color: t.signalCoral,
                      ),
                      filled: true,
                      fillColor: t.surfaceElevated,
                      border: OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(FolioMetrics.midRadius),
                        borderSide: BorderSide(
                          color: t.borderSubtle,
                          width: FolioMetrics.hairline,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(FolioMetrics.midRadius),
                        borderSide: BorderSide(
                          color: t.borderSubtle,
                          width: FolioMetrics.hairline,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(FolioMetrics.midRadius),
                        borderSide: BorderSide(
                          color: t.signalCoral,
                          width: 1.4,
                        ),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // IBAN / Payment Method Field
                  TextField(
                    controller: ibanController,
                    style: FolioTypography.body(
                      color: t.inkPrimary,
                      fontSize: 14,
                    ),
                    decoration: InputDecoration(
                      labelText: isLocalUser ? l10n.iban : l10n.paymentMethodInfo,
                      labelStyle: FolioTypography.body(
                        color: t.inkMuted,
                        fontSize: 13,
                      ),
                      hintText: isLocalUser ? "TR..." : l10n.paymentMethodHint,
                      hintStyle: FolioTypography.body(
                        color: t.inkMuted,
                        fontSize: 12.5,
                      ),
                      prefixIcon: Icon(
                        Icons.credit_card_rounded,
                        size: 20,
                        color: t.signalCoral,
                      ),
                      filled: true,
                      fillColor: t.surfaceElevated,
                      border: OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(FolioMetrics.midRadius),
                        borderSide: BorderSide(
                          color: t.borderSubtle,
                          width: FolioMetrics.hairline,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(FolioMetrics.midRadius),
                        borderSide: BorderSide(
                          color: t.borderSubtle,
                          width: FolioMetrics.hairline,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(FolioMetrics.midRadius),
                        borderSide: BorderSide(
                          color: t.signalCoral,
                          width: 1.4,
                        ),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Amount Field
                  TextField(
                    controller: amountController,
                    style: FolioTypography.display(
                      color: t.inkPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
                    decoration: InputDecoration(
                      labelText: "${l10n.amount} ($currencySym)",
                      labelStyle: FolioTypography.body(
                        color: t.inkMuted,
                        fontSize: 13,
                      ),
                      prefixIcon: Icon(
                        isLocalUser
                            ? Icons.currency_lira_rounded
                            : Icons.attach_money_rounded,
                        size: 20,
                        color: t.signalCoral,
                      ),
                      filled: true,
                      fillColor: t.surfaceElevated,
                      border: OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(FolioMetrics.midRadius),
                        borderSide: BorderSide(
                          color: t.borderSubtle,
                          width: FolioMetrics.hairline,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(FolioMetrics.midRadius),
                        borderSide: BorderSide(
                          color: t.borderSubtle,
                          width: FolioMetrics.hairline,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(FolioMetrics.midRadius),
                        borderSide: BorderSide(
                          color: t.signalCoral,
                          width: 1.4,
                        ),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                    ),
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                  ),
                  const SizedBox(height: 20),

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
                            final paymentInfo = ibanController.text.trim();
                            final double reqAmount =
                                double.tryParse(amountController.text) ?? 0;

                            if (fullName.isEmpty || paymentInfo.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text(l10n.fillAllFields)),
                              );
                              return;
                            }

                            if (isLocalUser && !_isValidTurkishIban(paymentInfo)) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Geçersiz TR IBAN numarası. TR ile başlayan 26 haneli geçerli IBAN girin.',
                                  ),
                                ),
                              );
                              return;
                            }

                            if (reqAmount < currentLimit) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    "${l10n.minWithdrawLimit} $currentLimit $currencySym",
                                  ),
                                ),
                              );
                              return;
                            }

                            if (reqAmount > maxWithdrawDisplay) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(l10n.insufficientBalance),
                                ),
                              );
                              return;
                            }

                            final scaffoldMessenger =
                                ScaffoldMessenger.of(context);
                            setModalState(() => isLoading = true);
                            try {
                              final res = await FirebaseFunctions.instance
                                  .httpsCallable('requestWithdrawal')
                                  .call({
                                'fullName': fullName,
                                'paymentInfo': paymentInfo,
                                'amount': reqAmount,
                                'currency': isLocalUser ? 'TL' : 'USD',
                              });
                              final resData = res.data as Map?;
                              if (resData?['success'] != true) {
                                throw Exception(l10n.insufficientBalance);
                              }

                              if (ctx.mounted) {
                                Navigator.pop(ctx);
                              }
                              if (!mounted) return;
                              scaffoldMessenger.showSnackBar(
                                SnackBar(
                                  content: Text(l10n.requestReceived),
                                  backgroundColor: t.statusSuccess,
                                ),
                              );
                            } catch (e) {
                              if (ctx.mounted) {
                                setModalState(() => isLoading = false);
                              }
                              if (mounted) {
                                scaffoldMessenger.showSnackBar(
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
            );
          },
        );
      },
    ).whenComplete(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        nameController.dispose();
        ibanController.dispose();
        amountController.dispose();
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
        appBar: AppBar(
          backgroundColor: t.bgCanvas,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          title: Text(
            l10n.writerWallet,
            style: FolioTypography.display(
              fontWeight: FontWeight.w800,
              fontSize: 20,
              color: t.inkPrimary,
            ),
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
        title: Row(
          children: [
            Flexible(
              child: FolioMonoBadge(
                label: folioUpper(context, l10n.writerWallet),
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
      ),
      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const SingleChildScrollView(child: WalletSkeleton());
          }

          final data = snapshot.data!.data() as Map<String, dynamic>?;
          if (data == null) {
            return Center(
              child: FolioTactileButton(
                label: l10n.activateWallet,
                leadingIcon: Icons.account_balance_wallet_outlined,
                onPressed: () =>
                    _createWallet(user.uid, user.email ?? "", user.displayName),
              ),
            );
          }

          final stats = (data['stats'] as Map<String, dynamic>?) ?? {};

          final int earnedCoins = stats['earnedCoins'] ?? 0;
          final double subNetTL = (stats['subscriptionRevenue'] ?? 0).toDouble();

          double totalNetDisplay;
          double coinGrossDisplay;
          double coinNetDisplay;
          if (isLocalUser) {
            coinGrossDisplay = earnedCoins * coinToTLRate;
            coinNetDisplay = coinGrossDisplay * (1 - giftTax);
            totalNetDisplay = coinNetDisplay + subNetTL;
          } else {
            coinGrossDisplay = earnedCoins * coinToUSDRate;
            coinNetDisplay = coinGrossDisplay * (1 - giftTax);
            totalNetDisplay = coinNetDisplay + (subNetTL / usdRate);
          }

          final double subGrossDisplay = isLocalUser
              ? (subNetTL / (1 - subTax))
              : ((subNetTL / usdRate) / (1 - subTax));

          final double totalNetTL =
              isLocalUser ? totalNetDisplay : (totalNetDisplay * usdRate);
          final double minLimit = isLocalUser ? minWithdrawTL : minWithdrawUSD;
          final bool canWithdraw = totalNetDisplay >= minLimit;

          return SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              children: [
                // — CODEX CREATOR CARD —
                _buildCreatorCard(
                  l10n: l10n,
                  totalNet: totalNetDisplay,
                  canWithdraw: canWithdraw,
                  minLimit: minLimit,
                  authorName: data['name'] ?? user.displayName ?? "Yazar",
                ),

                const SizedBox(height: 8),

                // — EARNINGS DETAIL CARDS —
                _buildEarningsDetail(
                  title: l10n.giftAndSales,
                  gross: coinGrossDisplay,
                  tax: "%${(giftTax * 100).toInt()}",
                  taxAmount: coinGrossDisplay * giftTax,
                  net: coinNetDisplay,
                  icon: Icons.card_giftcard_rounded,
                  accentColor: t.signalCoral,
                ),
                _buildEarningsDetail(
                  title: l10n.subscriptionRevenue,
                  gross: subGrossDisplay,
                  tax: "%${(subTax * 100).toInt()}",
                  taxAmount: subGrossDisplay * subTax,
                  net: isLocalUser ? subNetTL : (subNetTL / usdRate),
                  icon: Icons.auto_awesome_rounded,
                  accentColor: t.petrolTeal,
                ),

                const SizedBox(height: 16),

                // — WITHDRAW BUTTON —
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: FolioTactileButton(
                    label:
                        canWithdraw ? l10n.withdrawMoney : l10n.insufficientLimit,
                    leadingIcon:
                        canWithdraw ? Icons.send_rounded : Icons.lock_rounded,
                    expanded: true,
                    height: 52,
                    variant: canWithdraw
                        ? FolioButtonVariant.primaryCoral
                        : FolioButtonVariant.tonalSurface,
                    onPressed: canWithdraw
                        ? () => _showWithdrawalModal(context, totalNetTL, user.uid)
                        : null,
                  ),
                ),

                const SizedBox(height: 24),

                // — TRANSACTION HISTORY —
                _buildTransactionHeader(l10n),
                _buildTransactionList(user.uid, l10n, isLocalUser),
                const SizedBox(height: 40),
              ],
            ),
          );
        },
      ),
    );
  }

  // ═══════════════════════════════════════
  //  CODEX CREATOR CARD
  // ═══════════════════════════════════════
  Widget _buildCreatorCard({
    required AppLocalizations l10n,
    required double totalNet,
    required bool canWithdraw,
    required double minLimit,
    required String authorName,
  }) {
    final t = context.folio;
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: t.contrastBlock,
        borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
        border: Border.all(
          color: t.contrastInk.withValues(alpha: 0.1),
          width: FolioMetrics.hairline,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          // Geometric architectural accent corner
          Positioned(
            right: -28,
            top: -28,
            child: Container(
              width: 132,
              height: 132,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: t.signalCoral.withValues(alpha: 0.25),
                  width: 16,
                ),
              ),
            ),
          ),
          Positioned(
            right: 20,
            top: 20,
            child: Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: t.signalCoral,
                shape: BoxShape.circle,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Row: Brand & Contactless Icon
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    FolioMonoBadge(
                      label: folioUpper(
                        context,
                        'Codex ${AppLocalizations.of(context)!.authorLabel}',
                      ),
                      backgroundColor: t.signalCoral.withValues(alpha: 0.18),
                      textColor: t.signalCoral,
                      borderColor: t.signalCoral.withValues(alpha: 0.35),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 18),
                      child: Icon(
                        Icons.contactless_rounded,
                        color: t.contrastInk.withValues(alpha: 0.45),
                        size: 22,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 22),

                // Label: Total Earnings
                Text(
                  l10n.totalEarnings.toUpperCase(),
                  style: FolioTypography.mono(
                    color: t.contrastInk.withValues(alpha: 0.65),
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 6),

                // Big Balance
                Text(
                  "${totalNet.toStringAsFixed(2)} $currencySym",
                  style: FolioTypography.display(
                    color: t.contrastInk,
                    fontSize: 36,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.8,
                  ),
                ),
                const SizedBox(height: 18),

                // Bottom Row: Author Name & Status Pill
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        authorName,
                        overflow: TextOverflow.ellipsis,
                        style: FolioTypography.body(
                          color: t.contrastInk.withValues(alpha: 0.8),
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: (canWithdraw ? t.statusSuccess : t.statusDanger)
                            .withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(
                          FolioMetrics.innerRadius + 2,
                        ),
                        border: Border.all(
                          color:
                              (canWithdraw ? t.statusSuccess : t.statusDanger)
                                  .withValues(alpha: 0.4),
                          width: FolioMetrics.hairline,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            canWithdraw
                                ? Icons.check_circle_rounded
                                : Icons.lock_clock_rounded,
                            color:
                                canWithdraw ? t.statusSuccess : t.statusDanger,
                            size: 13,
                          ),
                          const SizedBox(width: 5),
                          Text(
                            canWithdraw
                                ? "Çekilebilir"
                                : "${l10n.minWithdrawLimit}: $minLimit $currencySym",
                            style: FolioTypography.mono(
                              color: canWithdraw
                                  ? t.statusSuccess
                                  : t.statusDanger,
                              fontSize: 10.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ═══════════════════════════════════════
  //  EARNINGS DETAIL CARDS
  // ═══════════════════════════════════════
  Widget _buildEarningsDetail({
    required String title,
    required double gross,
    required String tax,
    required double taxAmount,
    required double net,
    required IconData icon,
    required Color accentColor,
  }) {
    final t = context.folio;
    final l10n = AppLocalizations.of(context)!;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: FolioBentoCard(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: accentColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                    border: Border.all(
                      color: accentColor.withValues(alpha: 0.25),
                      width: FolioMetrics.hairline,
                    ),
                  ),
                  child: Icon(icon, color: accentColor, size: 19),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: FolioTypography.display(
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                      color: t.inkPrimary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            _buildRow(l10n.grossEarnings, "${gross.toStringAsFixed(2)} $currencySym"),
            _buildRow(
              "${l10n.systemDeduction} ($tax):",
              "-${taxAmount.toStringAsFixed(2)} $currencySym",
              color: t.statusDanger,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Divider(
                color: t.borderSubtle,
                height: 1,
              ),
            ),
            _buildRow(
              l10n.netEarnings,
              "${net.toStringAsFixed(2)} $currencySym",
              isBold: true,
              color: t.statusSuccess,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRow(String label, String value, {bool isBold = false, Color? color}) {
    final t = context.folio;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: FolioTypography.body(
              fontSize: 13,
              color: t.inkSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            value,
            style: FolioTypography.mono(
              fontSize: 13,
              fontWeight: isBold ? FontWeight.w700 : FontWeight.w600,
              color: color ?? t.inkPrimary,
            ),
          ),
        ],
      ),
    );
  }

  // ═══════════════════════════════════════
  //  TRANSACTION LIST
  // ═══════════════════════════════════════
  Widget _buildTransactionHeader(AppLocalizations l10n) {
    return FolioSectionHeader(
      title: l10n.lastTransactions,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    );
  }

  Widget _buildTransactionList(String uid, AppLocalizations l10n, bool isLocal) {
    final t = context.folio;
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('transactions')
          .where('authorId', isEqualTo: uid)
          .orderBy('timestamp', descending: true)
          .limit(10)
          .snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const SizedBox();
        final txs = snapshot.data!.docs;
        if (txs.isEmpty) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: FolioBentoCard(
              padding: const EdgeInsets.all(24),
              child: Center(
                child: Text(
                  l10n.noTransactions,
                  style: FolioTypography.body(
                    color: t.inkMuted,
                    fontSize: 13.5,
                  ),
                ),
              ),
            ),
          );
        }

        return ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: txs.length,
          itemBuilder: (context, index) {
            final tx = txs[index].data() as Map<String, dynamic>;
            final isSub = tx['type'].toString().contains('subscription');
            final int? duration = tx['durationMonths'];
            final double amt = (tx['amount'] as num).toDouble();

            final double taxRate = isSub ? subTax : giftTax;
            final double coinRate = isLocal ? coinToTLRate : coinToUSDRate;
            final double grossAmt =
                isSub ? (isLocal ? amt : amt / usdRate) : amt * coinRate;
            final double netAmt = grossAmt * (1 - taxRate);
            final double deduction = grossAmt * taxRate;

            final timestamp = tx['timestamp'] as Timestamp?;
            final dateStr = timestamp != null
                ? "${timestamp.toDate().day} ${_getMonthName(context, timestamp.toDate().month)} ${timestamp.toDate().hour}:${timestamp.toDate().minute.toString().padLeft(2, '0')}"
                : "";

            final Color txAccent = isSub ? t.petrolTeal : t.signalCoral;

            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: FolioBentoCard(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                child: Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: txAccent.withValues(alpha: 0.12),
                        borderRadius:
                            BorderRadius.circular(FolioMetrics.midRadius),
                        border: Border.all(
                          color: txAccent.withValues(alpha: 0.25),
                          width: FolioMetrics.hairline,
                        ),
                      ),
                      child: Icon(
                        isSub
                            ? Icons.auto_awesome_rounded
                            : Icons.card_giftcard_rounded,
                        color: txAccent,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          FutureBuilder<String>(
                            future: _resolveSupporterName(
                              tx['readerName']?.toString(),
                              (tx['readerId'] ?? tx['userId'])?.toString(),
                            ),
                            builder: (context, nameSnap) {
                              final supporter = nameSnap.data ??
                                  ((tx['readerName']?.toString().trim().isNotEmpty ??
                                          false)
                                      ? tx['readerName'].toString().trim()
                                      : 'Bir Okur');
                              final txType = (tx['type'] ?? '').toString();
                              final labelText = isSub
                                  ? "$supporter - ${duration ?? 1} ${l10n.months} ${l10n.subscriptionActive}"
                                  : txType == 'patronage'
                                      ? "$supporter · Melek Destekçi (${tx['storyTitle'] ?? ''})"
                                      : "$supporter ${l10n.tipSent}";
                              return Text(
                                labelText,
                                style: FolioTypography.display(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w700,
                                  color: t.inkPrimary,
                                ),
                              );
                            },
                          ),
                          const SizedBox(height: 3),
                          Text(
                            dateStr,
                            style: FolioTypography.mono(
                              fontSize: 11,
                              color: t.inkMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          "+${netAmt.toStringAsFixed(2)} $currencySym",
                          style: FolioTypography.mono(
                            fontWeight: FontWeight.w700,
                            color: isSub ? t.petrolTeal : t.statusSuccess,
                            fontSize: 13.5,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          "-${deduction.toStringAsFixed(2)} $currencySym",
                          style: FolioTypography.mono(
                            fontSize: 10.5,
                            color: t.statusDanger,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  String _getMonthName(BuildContext context, int month) {
    return DateFormat.MMM(Localizations.localeOf(context).toString())
        .format(DateTime(2024, month));
  }
}
