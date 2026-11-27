import 'dart:math' as math;
import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/store_provider.dart';
import '../providers/premium_provider.dart';

class PremiumScreen extends ConsumerStatefulWidget {
  const PremiumScreen({super.key});

  @override
  ConsumerState<PremiumScreen> createState() => _PremiumScreenState();
}

class _PremiumScreenState extends ConsumerState<PremiumScreen>
    with TickerProviderStateMixin {
  late final AnimationController _shimmerController;
  late final AnimationController _crownController;

  @override
  void initState() {
    super.initState();
    _shimmerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500),
    )..repeat();
    _crownController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _shimmerController.dispose();
    _crownController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;
    final isTr = l10n.localeName == 'tr';
    final size = MediaQuery.of(context).size;

    final storeState = ref.watch(storeProvider);
    final premiumState = ref.watch(premiumProvider);
    final storeNotifier = ref.read(storeProvider.notifier);
    final isPremium = premiumState.isActive;

    // Get subscription product price from store
    final subscription = storeState.subscriptionProduct;
    final priceText =
        subscription?.price ?? (isTr ? '139,00₺/ay' : '\$7.90/month');

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0A0A14) : const Color(0xFFF8F6FF),
      body: CustomScrollView(
        slivers: [
          // ─── Animated Header ───
          SliverToBoxAdapter(
            child: _buildHeader(isDark, isTr, isPremium, premiumState, size),
          ),

          // ─── If already premium, show active badge ───
          if (isPremium) ...[
            SliverToBoxAdapter(
              child: _buildActivePremiumCard(isDark, isTr, premiumState),
            ),
          ],

          // ─── Premium Features ───
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
              child: Text(
                isTr ? 'Premium Avantajları' : 'Premium Benefits',
                style: GoogleFonts.outfit(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: isDark ? Colors.white : Colors.black87,
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  _buildFeatureCard(
                    isDark: isDark,
                    icon: Icons.block_rounded,
                    iconColor: Colors.redAccent,
                    title: l10n.premiumFeatureNoAds,
                    subtitle: isTr
                        ? 'Tüm reklamlar kaldırılır, kesintisiz okuma deneyimi.'
                        : 'All ads removed for uninterrupted reading.',
                  ),
                  const SizedBox(height: 12),
                  _buildFeatureCard(
                    isDark: isDark,
                    icon: Icons.monetization_on_rounded,
                    iconColor: Colors.amber,
                    title: l10n.premiumFeatureMonthlyCoins,
                    subtitle: isTr
                        ? 'Her ay hesabınıza otomatik olarak 45 Codex Coin yüklenir.'
                        : '45 Codex Coins credited to your account automatically every month.',
                  ),
                  const SizedBox(height: 12),
                  _buildFeatureCard(
                    isDark: isDark,
                    icon: Icons.workspace_premium_rounded,
                    iconColor: Colors.orange,
                    title: l10n.premiumFeatureBadge,
                    subtitle: isTr
                        ? 'Profilinizde ve yorumlarınızda özel premium rozeti görünür.'
                        : 'An exclusive badge appears on your profile and comments.',
                  ),
                ],
              ),
            ),
          ),

          // ─── Price & Subscribe Button ───
          if (!isPremium) ...[
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 28, 20, 0),
                child: _buildPriceCard(
                    isDark, isTr, priceText, storeState, storeNotifier, subscription),
              ),
            ),

            // Restore purchases link
            SliverToBoxAdapter(
              child: Center(
                child: TextButton(
                  onPressed: () {
                    ref.read(premiumProvider.notifier).restorePurchases();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(isTr
                            ? 'Satın almalar geri yükleniyor...'
                            : 'Restoring purchases...'),
                        backgroundColor: Colors.orange,
                      ),
                    );
                  },
                  child: Text(
                    isTr ? 'Satın almaları geri yükle' : 'Restore purchases',
                    style: GoogleFonts.outfit(
                      color: isDark ? Colors.white38 : Colors.grey,
                      fontSize: 13,
                    ),
                  ),
                ),
              ),
            ),
          ],

          // ─── Disclaimer & Legal Links (Apple Guideline 3.1.2) ───
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 40),
              child: Column(
                children: [
                  Text(
                    isTr
                        ? (!kIsWeb && (Platform.isIOS || Platform.isMacOS)
                            ? 'Codex Premium (1 Aylık Abonelik - $priceText). Ödeme Apple Hesabınızdan tahsil edilir. Süre bitiminden en az 24 saat önce iptal edilmezse otomatik olarak yenilenir. App Store Hesap Ayarlarından yönetilebilir.'
                            : 'Codex Premium (1 Aylık Abonelik - $priceText). Abonelik Google Play üzerinden yönetilir. Süre bitiminden en az 24 saat önce iptal edilmezse otomatik olarak yenilenir.')
                        : (!kIsWeb && (Platform.isIOS || Platform.isMacOS)
                            ? 'Codex Premium (1 Month Subscription - $priceText). Payment is charged to your Apple Account. Auto-renews unless cancelled at least 24 hours before the end of the current period. Manage in App Store Account Settings.'
                            : 'Codex Premium (1 Month Subscription - $priceText). Subscription managed through Google Play. Auto-renews unless cancelled at least 24 hours before the end of the current period.'),
                    textAlign: TextAlign.center,
                    style: GoogleFonts.outfit(
                      fontSize: 11,
                      color: isDark ? Colors.white38 : Colors.grey.shade600,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 16,
                    children: [
                      TextButton(
                        onPressed: () => _showLegalDialog(
                          context,
                          l10n.privacyPolicyTitle,
                          l10n.privacyPolicyContent,
                        ),
                        child: Text(
                          l10n.privacyPolicyTitle,
                          style: GoogleFonts.outfit(
                            fontSize: 12,
                            decoration: TextDecoration.underline,
                            color: isDark ? Colors.white60 : Colors.deepPurple,
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: () => _showLegalDialog(
                          context,
                          l10n.termsOfUseTitle,
                          l10n.termsOfUseContent,
                        ),
                        child: Text(
                          l10n.termsOfUseTitle,
                          style: GoogleFonts.outfit(
                            fontSize: 12,
                            decoration: TextDecoration.underline,
                            color: isDark ? Colors.white60 : Colors.deepPurple,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─── Animated Header with Crown ───
  Widget _buildHeader(bool isDark, bool isTr, bool isPremium,
      PremiumState premiumState, Size size) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isPremium
              ? [Colors.green.shade800, Colors.green.shade600]
              : [const Color(0xFF2D1B69), const Color(0xFF4A2C8A)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          child: Column(
            children: [
              // Top bar
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios_rounded,
                        color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Spacer(),
                  if (isPremium)
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        l10n.premiumActive,
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 16),

              // Animated crown
              AnimatedBuilder(
                animation: _crownController,
                builder: (context, child) {
                  final scale =
                      1.0 + 0.06 * math.sin(_crownController.value * math.pi);
                  return Transform.scale(
                    scale: scale,
                    child: Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          colors: [
                            Colors.amber.withValues(alpha: 0.3),
                            Colors.transparent,
                          ],
                        ),
                      ),
                      child: Icon(
                        isPremium
                            ? Icons.verified_rounded
                            : Icons.workspace_premium_rounded,
                        size: 48,
                        color: Colors.amber,
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 16),

              Text(l10n.premiumSubscription, style: GoogleFonts.merriweather(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                isPremium
                    ? (isTr
                        ? 'Premium üyeliğiniz aktif!'
                        : 'Your premium membership is active!')
                    : (isTr
                        ? 'Okuma deneyiminizi bir üst seviyeye taşıyın'
                        : 'Take your reading experience to the next level'),
                textAlign: TextAlign.center,
                style: GoogleFonts.outfit(
                  fontSize: 14,
                  color: Colors.white.withValues(alpha: 0.8),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ─── Active Premium Card ───
  Widget _buildActivePremiumCard(
      bool isDark, bool isTr, PremiumState premiumState) {
    String? expiryText;
    if (premiumState.premiumExpiryDate != null) {
      final d = premiumState.premiumExpiryDate!;
      expiryText =
          '${d.day.toString().padLeft(2, '0')}.${d.month.toString().padLeft(2, '0')}.${d.year}';
    }
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 4),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.green.withValues(alpha: isDark ? 0.15 : 0.08),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: Colors.green.withValues(alpha: 0.3),
          ),
        ),
        child: Row(
          children: [
            const Icon(Icons.check_circle_rounded,
                color: Colors.green, size: 28),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isTr ? 'Üyeliğiniz Aktif' : 'Membership Active',
                    style: GoogleFonts.outfit(
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                      color: isDark ? Colors.white : Colors.black87,
                    ),
                  ),
                  if (expiryText != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      l10n.premiumExpiryDate(expiryText),
                      style: GoogleFonts.outfit(
                        fontSize: 12,
                        color: isDark ? Colors.white54 : Colors.grey.shade600,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── Feature Card ───
  Widget _buildFeatureCard({
    required bool isDark,
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? Colors.white10 : Colors.grey.shade200,
        ),
        boxShadow: isDark
            ? null
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: iconColor.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: iconColor, size: 24),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.outfit(
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: GoogleFonts.outfit(
                    fontSize: 12,
                    color: isDark ? Colors.white54 : Colors.grey.shade600,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ─── Price Card with Animated Subscribe Button ───
  Widget _buildPriceCard(bool isDark, bool isTr, String priceText,
      StoreState storeState, Store storeNotifier, dynamic subscription) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isDark
              ? [const Color(0xFF1A1033), const Color(0xFF251745)]
              : [const Color(0xFFF3EDFF), const Color(0xFFEDE4FF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.orange.withValues(alpha: isDark ? 0.3 : 0.15),
        ),
      ),
      child: Column(
        children: [
          // Price
          Text(
            priceText,
            style: GoogleFonts.outfit(
              fontSize: 32,
              fontWeight: FontWeight.w800,
              color: isDark ? Colors.white : Colors.orange.shade800,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            isTr ? 'aylık abonelik' : 'monthly subscription',
            style: GoogleFonts.outfit(
              fontSize: 13,
              color: isDark ? Colors.white54 : Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 20),

          // Animated subscribe button
          AnimatedBuilder(
            animation: _shimmerController,
            builder: (context, child) {
              return Container(
                width: double.infinity,
                height: 56,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: const [
                      Color(0xFF6C3AE0),
                      Color(0xFF8B5CF6),
                      Color(0xFF6C3AE0),
                    ],
                    stops: [
                      (_shimmerController.value - 0.3).clamp(0.0, 1.0),
                      _shimmerController.value,
                      (_shimmerController.value + 0.3).clamp(0.0, 1.0),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.orange.withValues(alpha: 0.4),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: ElevatedButton(
                  onPressed:
                      storeState.isPurchasing || subscription == null
                          ? null
                          : () => storeNotifier.purchaseSubscription(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: storeState.isPurchasing
                      ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.5,
                            color: Colors.white,
                          ),
                        )
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.workspace_premium_rounded,
                                color: Colors.amber, size: 22),
                            const SizedBox(width: 10),
                            Text(
                              isTr ? 'Premium\'a Geç' : 'Go Premium',
                              style: GoogleFonts.outfit(
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  void _showLegalDialog(BuildContext context, String title, String content) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: isDark ? const Color(0xFF161522) : Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          title,
          style: GoogleFonts.outfit(fontWeight: FontWeight.w700, fontSize: 17),
        ),
        content: SizedBox(
          width: double.maxFinite,
          child: SingleChildScrollView(
            child: Text(
              content,
              style: GoogleFonts.outfit(
                fontSize: 13,
                height: 1.5,
                color: isDark ? Colors.white70 : Colors.black87,
              ),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(
              l10n.close.toUpperCase(),
              style: GoogleFonts.outfit(
                fontWeight: FontWeight.w700,
                color: Colors.orange,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ignore: unused_element
AppLocalizations get l10n => throw UnimplementedError();
