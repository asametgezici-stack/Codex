import os

file_path = r'c:\Projeler\Codex Surumler Kaynak Dosyalar\Codex_V3.1.13+42_Mac\lib\screens\wallet_screen.dart'

content = '''import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:intl/intl.dart';
import '../services/currency_service.dart';
import '../services/app_config_service.dart';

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
    final userRef = FirebaseFirestore.instance.collection('users').doc(uid);
    final userSnap = await userRef.get();
    final data = userSnap.data() ?? {};

    String effectiveName = (name != null && name.trim().isNotEmpty && name != 'User')
        ? name.trim()
        : (data['name'] ?? 'Okur');
    String effectiveUsername = data['username'] ?? '@new_user';

    await userRef.set({
      'email': email,
      'name': effectiveName,
      'codexCoins': data['codexCoins'] ?? 0,
      'stats': {
        'earnedCoins': 0,
        'subscriptionRevenue': 0.0,
        'works': 0,
        'followers': 0,
        'following': 0,
        'words': 0,
        'books': 0,
        'chapters': 0,
        'ratings': 0,
        'comments': 0,
        'valid_chapters': 0,
        'streak': 0,
        'library_count': 0,
        'written_words': 0,
      },
      'username': effectiveUsername,
      'bio': data['bio'] ?? 'Hello!',
      'profilePic': data['profilePic'] ?? 'https://picsum.photos/150',
      'coverPic': data['coverPic'] ?? 'https://picsum.photos/600/300?blur=2',
      'joinedAt': data['joinedAt'] ?? FieldValue.serverTimestamp(),
      'genres': data['genres'] ?? ['General'],
      'isDeleted': false,
    }, SetOptions(merge: true));

    if (mounted) setState(() {});
  }

  void _showWithdrawalModal(
    BuildContext context,
    double maxAmountTL,
    String uid,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final nameController = TextEditingController();
    final ibanController = TextEditingController();
    final amountController = TextEditingController();
    bool isLoading = false;

    final double currentLimit = isLocalUser ? minWithdrawTL : minWithdrawUSD;
    final double maxWithdrawDisplay = _convertToLocale(maxAmountTL);
    final isDark = Theme.of(context).brightness == Brightness.dark;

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
            return BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
              child: Container(
                decoration: BoxDecoration(
                  color: isDark
                      ? const Color(0xFF13121C).withValues(alpha: 0.96)
                      : Colors.white.withValues(alpha: 0.96),
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
                  border: Border.all(
                    color: isDark ? Colors.white.withValues(alpha: 0.1) : Colors.black.withValues(alpha: 0.06),
                  ),
                ),
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom + 24,
                  left: 24,
                  right: 24,
                  top: 16,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Drag Handle
                    Center(
                      child: Container(
                        width: 36,
                        height: 4,
                        decoration: BoxDecoration(
                          color: isDark ? Colors.white24 : Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(100),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.orange.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(Icons.account_balance_wallet_rounded, color: Colors.orange, size: 22),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.withdrawalRequest,
                                style: GoogleFonts.outfit(
                                  fontSize: 19,
                                  fontWeight: FontWeight.w800,
                                  color: isDark ? Colors.white : Colors.black87,
                                ),
                              ),
                              Text(
                                "${l10n.withdrawableAmount}: ${maxWithdrawDisplay.toStringAsFixed(2)} $currencySym",
                                style: GoogleFonts.outfit(
                                  fontSize: 13,
                                  color: Colors.grey.shade400,
                                  fontWeight: FontWeight.w500,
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
                            final isSelected = double.tryParse(amountController.text) == val;
                            return Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: ChoiceChip(
                                label: Text(
                                  "${val.toInt()} $currencySym",
                                  style: GoogleFonts.outfit(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 12,
                                    color: isSelected ? Colors.white : (isDark ? Colors.white70 : Colors.black87),
                                  ),
                                ),
                                selected: isSelected,
                                selectedColor: Colors.orange.shade700,
                                backgroundColor: isDark ? Colors.white.withValues(alpha: 0.06) : Colors.grey.shade100,
                                onSelected: (_) {
                                  setModalState(() {
                                    amountController.text = val.toString();
                                  });
                                },
                              ),
                            );
                          }),
                          ChoiceChip(
                            label: Text(
                              "${maxWithdrawDisplay.toStringAsFixed(0)} $currencySym (Tümü)",
                              style: GoogleFonts.outfit(
                                fontWeight: FontWeight.w700,
                                fontSize: 12,
                                color: Colors.orangeAccent,
                              ),
                            ),
                            selected: false,
                            backgroundColor: Colors.orange.withValues(alpha: 0.1),
                            onSelected: (_) {
                              setModalState(() {
                                amountController.text = maxWithdrawDisplay.toStringAsFixed(2);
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
                      style: GoogleFonts.outfit(color: isDark ? Colors.white : Colors.black87, fontSize: 14),
                      decoration: InputDecoration(
                        labelText: l10n.fullName,
                        labelStyle: GoogleFonts.outfit(color: Colors.grey, fontSize: 13),
                        prefixIcon: const Icon(Icons.person_rounded, size: 20, color: Colors.orangeAccent),
                        filled: true,
                        fillColor: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.grey.shade50,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // IBAN / Payment Method Field
                    TextField(
                      controller: ibanController,
                      style: GoogleFonts.outfit(color: isDark ? Colors.white : Colors.black87, fontSize: 14),
                      decoration: InputDecoration(
                        labelText: isLocalUser ? l10n.iban : l10n.paymentMethodInfo,
                        labelStyle: GoogleFonts.outfit(color: Colors.grey, fontSize: 13),
                        hintText: isLocalUser ? "TR..." : l10n.paymentMethodHint,
                        hintStyle: GoogleFonts.outfit(color: Colors.grey.shade600, fontSize: 12),
                        prefixIcon: const Icon(Icons.credit_card_rounded, size: 20, color: Colors.orangeAccent),
                        filled: true,
                        fillColor: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.grey.shade50,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Amount Field
                    TextField(
                      controller: amountController,
                      style: GoogleFonts.outfit(color: isDark ? Colors.white : Colors.black87, fontSize: 16, fontWeight: FontWeight.bold),
                      decoration: InputDecoration(
                        labelText: "${l10n.amount} ($currencySym)",
                        labelStyle: GoogleFonts.outfit(color: Colors.grey, fontSize: 13),
                        prefixIcon: Icon(
                          isLocalUser ? Icons.currency_lira_rounded : Icons.attach_money_rounded,
                          size: 20,
                          color: Colors.orangeAccent,
                        ),
                        filled: true,
                        fillColor: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.grey.shade50,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      ),
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    ),
                    const SizedBox(height: 20),

                    // Submit Button
                    Container(
                      width: double.infinity,
                      height: 52,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.orange.shade600, Colors.deepOrangeAccent],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.deepOrangeAccent.withValues(alpha: 0.3),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: ElevatedButton(
                        onPressed: isLoading
                            ? null
                            : () async {
                                final double reqAmount = double.tryParse(amountController.text) ?? 0;

                                if (reqAmount < currentLimit) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text("${l10n.minWithdrawLimit} $currentLimit $currencySym"),
                                    ),
                                  );
                                  return;
                                }

                                if (reqAmount > maxWithdrawDisplay) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text(l10n.insufficientBalance)),
                                  );
                                  return;
                                }

                                setModalState(() => isLoading = true);
                                try {
                                  await FirebaseFirestore.instance.collection('withdrawal_requests').add({
                                    'userId': uid,
                                    'fullName': nameController.text.trim(),
                                    'paymentInfo': ibanController.text.trim(),
                                    'amount': reqAmount,
                                    'currency': currencySym,
                                    'status': 'pending',
                                    'requestedAt': FieldValue.serverTimestamp(),
                                  });

                                  if (mounted) {
                                    Navigator.pop(ctx);
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(l10n.requestReceived),
                                        backgroundColor: Colors.green,
                                      ),
                                    );
                                  }
                                } catch (e) {
                                  setModalState(() => isLoading = false);
                                }
                              },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        ),
                        child: isLoading
                            ? const SizedBox(
                                width: 22,
                                height: 22,
                                child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                              )
                            : Text(
                                l10n.submitRequest,
                                style: GoogleFonts.outfit(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 16,
                                  color: Colors.white,
                                ),
                              ),
                      ),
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

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final user = FirebaseAuth.instance.currentUser;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (user == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.writerWallet)),
        body: Center(child: Text(l10n.pleaseLogin)),
      );
    }

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0A0A12) : const Color(0xFFF8F9FD),
      appBar: AppBar(
        title: Text(
          l10n.writerWallet,
          style: GoogleFonts.outfit(
            fontWeight: FontWeight.w800,
            letterSpacing: -0.5,
            fontSize: 20,
            color: isDark ? Colors.white : Colors.black87,
          ),
        ),
        elevation: 0,
        backgroundColor: Colors.transparent,
        centerTitle: true,
      ),
      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final data = snapshot.data!.data() as Map<String, dynamic>?;
          if (data == null) {
            return Center(
              child: ElevatedButton(
                onPressed: () => _createWallet(user.uid, user.email ?? "", user.displayName),
                child: Text(l10n.activateWallet),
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

          final double totalNetTL = isLocalUser ? totalNetDisplay : (totalNetDisplay * usdRate);
          final double minLimit = isLocalUser ? minWithdrawTL : minWithdrawUSD;
          final bool canWithdraw = totalNetDisplay >= minLimit;

          return SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              children: [
                // — CODEX CREATOR CARD (Apple Wallet / Revolut Style) —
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
                  accentColor: Colors.orange,
                ),
                _buildEarningsDetail(
                  title: l10n.subscriptionRevenue,
                  gross: subGrossDisplay,
                  tax: "%${(subTax * 100).toInt()}",
                  taxAmount: subGrossDisplay * subTax,
                  net: isLocalUser ? subNetTL : (subNetTL / usdRate),
                  icon: Icons.auto_awesome_rounded,
                  accentColor: const Color(0xFF6C5CE7),
                ),

                const SizedBox(height: 14),

                // — WITHDRAW BUTTON —
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Container(
                    width: double.infinity,
                    height: 54,
                    decoration: BoxDecoration(
                      gradient: canWithdraw
                          ? LinearGradient(
                              colors: [Colors.orange.shade600, Colors.deepOrangeAccent],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            )
                          : null,
                      color: canWithdraw ? null : (isDark ? Colors.white.withValues(alpha: 0.08) : Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: canWithdraw
                          ? [
                              BoxShadow(
                                color: Colors.deepOrangeAccent.withValues(alpha: 0.35),
                                blurRadius: 16,
                                offset: const Offset(0, 4),
                              ),
                            ]
                          : null,
                    ),
                    child: ElevatedButton(
                      onPressed: canWithdraw ? () => _showWithdrawalModal(context, totalNetTL, user.uid) : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            canWithdraw ? Icons.send_rounded : Icons.lock_rounded,
                            color: canWithdraw ? Colors.white : Colors.grey,
                            size: 18,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            canWithdraw ? l10n.withdrawMoney : l10n.insufficientLimit,
                            style: GoogleFonts.outfit(
                              fontWeight: FontWeight.w700,
                              fontSize: 16,
                              color: canWithdraw ? Colors.white : Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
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
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          colors: [
            Color(0xFF241B3B),
            Color(0xFF161226),
            Color(0xFF0F0E18),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(
          color: Colors.orangeAccent.withValues(alpha: 0.25),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF6C5CE7).withValues(alpha: 0.15),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          children: [
            // Ambient glow orb top right
            Positioned(
              right: -30,
              top: -30,
              child: Container(
                width: 140,
                height: 140,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.orangeAccent.withValues(alpha: 0.12),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top Row: Brand & Contactless Icon
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.orange.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: Colors.orange.withValues(alpha: 0.3)),
                            ),
                            child: Text(
                              "CODEX CREATOR",
                              style: GoogleFonts.outfit(
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1.5,
                                color: Colors.orangeAccent,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const Icon(
                        Icons.contactless_rounded,
                        color: Colors.white38,
                        size: 24,
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Label: Total Earnings
                  Text(
                    l10n.totalEarnings.toUpperCase(),
                    style: GoogleFonts.outfit(
                      color: Colors.white54,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 6),

                  // Big Balance
                  Text(
                    "${totalNet.toStringAsFixed(2)} $currencySym",
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 38,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Bottom Row: Author Name & Status Pill
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        authorName,
                        style: GoogleFonts.outfit(
                          color: Colors.white70,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: canWithdraw
                              ? Colors.green.withValues(alpha: 0.15)
                              : Colors.redAccent.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: canWithdraw
                                ? Colors.green.withValues(alpha: 0.3)
                                : Colors.redAccent.withValues(alpha: 0.3),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              canWithdraw ? Icons.check_circle_rounded : Icons.lock_clock_rounded,
                              color: canWithdraw ? Colors.greenAccent : Colors.redAccent,
                              size: 13,
                            ),
                            const SizedBox(width: 5),
                            Text(
                              canWithdraw
                                  ? "Çekilebilir"
                                  : "${l10n.minWithdrawLimit}: $minLimit $currencySym",
                              style: GoogleFonts.outfit(
                                color: canWithdraw ? Colors.greenAccent : Colors.redAccent,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF13121C) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark ? Colors.white.withValues(alpha: 0.07) : Colors.black.withValues(alpha: 0.05),
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: accentColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: accentColor, size: 20),
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: GoogleFonts.outfit(
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                  color: isDark ? Colors.white : Colors.black87,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          _buildRow(l10n.grossEarnings, "${gross.toStringAsFixed(2)} $currencySym"),
          _buildRow("${l10n.systemDeduction} ($tax):", "-${taxAmount.toStringAsFixed(2)} $currencySym", color: Colors.redAccent),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Divider(
              color: isDark ? Colors.white.withValues(alpha: 0.07) : Colors.black.withValues(alpha: 0.05),
              height: 1,
            ),
          ),
          _buildRow(
            l10n.netEarnings,
            "${net.toStringAsFixed(2)} $currencySym",
            isBold: true,
            color: const Color(0xFF00F593),
          ),
        ],
      ),
    );
  }

  Widget _buildRow(String label, String value, {bool isBold = false, Color? color}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: GoogleFonts.outfit(
              fontSize: 13,
              color: Colors.grey.shade400,
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            value,
            style: GoogleFonts.outfit(
              fontSize: 13,
              fontWeight: isBold ? FontWeight.w800 : FontWeight.w600,
              color: color ?? Colors.white,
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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          l10n.lastTransactions,
          style: GoogleFonts.outfit(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.5,
            color: isDark ? Colors.white : Colors.black87,
          ),
        ),
      ),
    );
  }

  Widget _buildTransactionList(String uid, AppLocalizations l10n, bool isLocal) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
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
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Text(
                l10n.noTransactions,
                style: GoogleFonts.outfit(color: Colors.grey, fontSize: 14),
              ),
            ),
          );
        }

        return ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          itemCount: txs.length,
          itemBuilder: (context, index) {
            final tx = txs[index].data() as Map<String, dynamic>;
            final isSub = tx['type'].toString().contains('subscription');
            final int? duration = tx['durationMonths'];
            final double amt = (tx['amount'] as num).toDouble();

            final double taxRate = isSub ? subTax : giftTax;
            final double coinRate = isLocal ? coinToTLRate : coinToUSDRate;
            final double grossAmt = isSub ? (isLocal ? amt : amt / usdRate) : amt * coinRate;
            final double netAmt = grossAmt * (1 - taxRate);
            final double deduction = grossAmt * taxRate;

            final timestamp = tx['timestamp'] as Timestamp?;
            final dateStr = timestamp != null
                ? "${timestamp.toDate().day} ${_getMonthName(context, timestamp.toDate().month)} ${timestamp.toDate().hour}:${timestamp.toDate().minute.toString().padLeft(2, '0')}"
                : "";

            return Container(
              margin: const EdgeInsets.only(bottom: 10),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF13121C) : Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isDark ? Colors.white.withValues(alpha: 0.06) : Colors.black.withValues(alpha: 0.04),
                ),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                leading: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: (isSub ? const Color(0xFF6C5CE7) : Colors.orange).withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    isSub ? Icons.auto_awesome_rounded : Icons.card_giftcard_rounded,
                    color: isSub ? const Color(0xFF6C5CE7) : Colors.orange,
                    size: 22,
                  ),
                ),
                title: Text(
                  isSub
                      ? "${tx['readerName']} - ${duration ?? 1} ${l10n.months} ${l10n.subscriptionActive}"
                      : "${tx['readerName']} ${l10n.tipSent}",
                  style: GoogleFonts.outfit(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
                subtitle: Text(
                  dateStr,
                  style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey.shade500),
                ),
                trailing: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      "+${netAmt.toStringAsFixed(2)} $currencySym",
                      style: GoogleFonts.outfit(
                        fontWeight: FontWeight.w800,
                        color: isSub ? const Color(0xFF6C5CE7) : const Color(0xFF00F593),
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      "-${deduction.toStringAsFixed(2)} $currencySym",
                      style: GoogleFonts.outfit(
                        fontSize: 10,
                        color: Colors.redAccent,
                        fontWeight: FontWeight.w600,
                      ),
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
'''

with open(file_path, 'w', encoding='utf-8') as f:
    f.write(content)

print("Successfully updated wallet_screen.dart with modern design")
