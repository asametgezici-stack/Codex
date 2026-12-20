import 'package:cloud_firestore/cloud_firestore.dart';

/// Single-source-of-truth Codex Dual-Region Coin Economy Config (v3).
/// Mirrors `functions/economy.js` (`TR 3.00 TL / Global $0.25`, post-store/tax
/// net pool `1.75 TL / $0.145`, Founding Author 0% platform fee, Standard 70% share).
class EconomyConfig {
  final double baseCoinPriceTL;
  final double baseCoinPriceUSD;
  final double cheapestPackageCoinTL;
  final double cheapestPackageCoinUSD;
  final double netCoinValueTL;
  final double netCoinValueUSD;
  final double legacyCoinNetTL;
  final double authorShare;
  final double foundingAuthorShare;
  final double bonusAuthorShare;
  final double coinPayoutTL;
  final double coinPayoutUSD;
  final double foundingPayoutTL;
  final double foundingPayoutUSD;
  final double usdToTlRate;
  final double withdrawalTaxRate;
  final double minWithdrawTL;
  final double minWithdrawUSD;
  final double maxWithdrawTL;
  final int minChapterPrice;
  final int maxChapterPrice;
  final int minWriterSubCoins;
  final double maxWriterSubTL;
  final int maxWriterSubCoins;
  final double premiumMonthlyPriceTL;
  final double premiumMonthlyPriceUSD;
  final int version;

  const EconomyConfig({
    this.baseCoinPriceTL = 3.0,
    this.baseCoinPriceUSD = 0.25,
    this.cheapestPackageCoinTL = 2.55,
    this.cheapestPackageCoinUSD = 0.21,
    this.netCoinValueTL = 1.75,
    this.netCoinValueUSD = 0.145,
    this.legacyCoinNetTL = 1.0,
    this.authorShare = 0.70,
    this.foundingAuthorShare = 1.0,
    this.bonusAuthorShare = 0.10,
    this.coinPayoutTL = 1.225,
    this.coinPayoutUSD = 0.1015,
    this.foundingPayoutTL = 1.75,
    this.foundingPayoutUSD = 0.145,
    this.usdToTlRate = 42.0,
    this.withdrawalTaxRate = 0.0,
    this.minWithdrawTL = 250.0,
    this.minWithdrawUSD = 25.0,
    this.maxWithdrawTL = 500000.0,
    this.minChapterPrice = 1,
    this.maxChapterPrice = 100,
    this.minWriterSubCoins = 5,
    this.maxWriterSubTL = 225.0,
    this.maxWriterSubCoins = 75,
    this.premiumMonthlyPriceTL = 219.99,
    this.premiumMonthlyPriceUSD = 14.99,
    this.version = 3,
  });

  static const EconomyConfig defaults = EconomyConfig();

  factory EconomyConfig.fromMap(Map<String, dynamic>? data) {
    if (data == null) return defaults;
    // Match `functions/economy.js`: if remote Firestore doc is still an older v1/v2 doc,
    // enforce v3 defaults for dual-region fields so clients never regress to stale 2 TL rates.
    final bool isV3 = ((data['version'] as num?)?.toInt() ?? 0) >= 3;
    final Map<String, dynamic> src = isV3 ? data : const <String, dynamic>{};

    double readDouble(String k, double fb, double min, double max) {
      final raw = src[k];
      if (raw is num && raw.isFinite) {
        return raw.toDouble().clamp(min, max);
      }
      return fb;
    }

    int readInt(String k, int fb, int min, int max) {
      final raw = src[k];
      if (raw is num && raw.isFinite) {
        return raw.round().clamp(min, max);
      }
      return fb;
    }

    double round4(double v) => (v * 10000).roundToDouble() / 10000;

    final netCoinValueTL = readDouble('netCoinValueTL', 1.75, 0.20, 50.0);
    final netCoinValueUSD = readDouble('netCoinValueUSD', 0.145, 0.01, 5.0);
    final authorShare = readDouble('authorShare', 0.70, 0.10, 0.95);
    final foundingAuthorShare =
        readDouble('foundingAuthorShare', 1.0, 0.70, 1.0);
    final coinPayoutTL = round4(netCoinValueTL * authorShare);
    final coinPayoutUSD = round4(netCoinValueUSD * authorShare);
    final foundingPayoutTL = round4(netCoinValueTL * foundingAuthorShare);
    final foundingPayoutUSD = round4(netCoinValueUSD * foundingAuthorShare);

    return EconomyConfig(
      baseCoinPriceTL: readDouble('baseCoinPriceTL', 3.0, 0.50, 100.0),
      baseCoinPriceUSD: readDouble('baseCoinPriceUSD', 0.25, 0.05, 10.0),
      cheapestPackageCoinTL:
          readDouble('cheapestPackageCoinTL', 2.55, 0.40, 100.0),
      cheapestPackageCoinUSD:
          readDouble('cheapestPackageCoinUSD', 0.21, 0.04, 10.0),
      netCoinValueTL: netCoinValueTL,
      netCoinValueUSD: netCoinValueUSD,
      legacyCoinNetTL: readDouble('legacyCoinNetTL', 1.0, 0.10, 10.0),
      authorShare: authorShare,
      foundingAuthorShare: foundingAuthorShare,
      bonusAuthorShare: readDouble('bonusAuthorShare', 0.10, 0.0, 0.50),
      coinPayoutTL: coinPayoutTL,
      coinPayoutUSD: coinPayoutUSD,
      foundingPayoutTL: foundingPayoutTL,
      foundingPayoutUSD: foundingPayoutUSD,
      usdToTlRate: readDouble('usdToTlRate', 42.0, 1.0, 500.0),
      withdrawalTaxRate: readDouble('withdrawalTaxRate', 0.0, 0.0, 0.40),
      minWithdrawTL: readDouble('minWithdrawTL', 250.0, 20.0, 50000.0),
      minWithdrawUSD: readDouble('minWithdrawUSD', 25.0, 5.0, 5000.0),
      maxWithdrawTL: readDouble('maxWithdrawTL', 500000.0, 1000.0, 2000000.0),
      minChapterPrice: readInt('minChapterPrice', 1, 1, 50),
      maxChapterPrice: readInt('maxChapterPrice', 100, 5, 1000),
      minWriterSubCoins: readInt('minWriterSubCoins', 5, 1, 50),
      maxWriterSubTL: readDouble('maxWriterSubTL', 225.0, 20.0, 2000.0),
      maxWriterSubCoins: readInt('maxWriterSubCoins', 75, 5, 500),
      premiumMonthlyPriceTL:
          readDouble('premiumMonthlyPriceTL', 219.99, 10.0, 5000.0),
      premiumMonthlyPriceUSD:
          readDouble('premiumMonthlyPriceUSD', 14.99, 1.0, 500.0),
      version: 3,
    );
  }

  /// Anti-abuse writer monthly subscription cap: max `225 TL` equivalent (`75` Coins at 3 TL/coin),
  /// enforced identically for both Turkey and global users.
  int get effectiveMaxWriterSubCoins {
    final byTl = baseCoinPriceTL > 0
        ? (maxWriterSubTL / baseCoinPriceTL).floor()
        : maxWriterSubCoins;
    final capped = maxWriterSubCoins < byTl ? maxWriterSubCoins : byTl;
    return capped < minWriterSubCoins ? minWriterSubCoins : capped;
  }

  double get effectiveMaxWriterSubTL =>
      effectiveMaxWriterSubCoins * baseCoinPriceTL;

  double get effectiveMaxWriterSubUSD =>
      effectiveMaxWriterSubCoins * baseCoinPriceUSD;

  int clampWriterSubPrice(num? raw) {
    final n = raw?.toInt() ?? 50;
    if (n <= 0) {
      return 50.clamp(minWriterSubCoins, effectiveMaxWriterSubCoins);
    }
    return n.clamp(minWriterSubCoins, effectiveMaxWriterSubCoins);
  }

  static List<String> parseBenefitsList(dynamic raw) {
    final List<String> items = [];
    if (raw is List) {
      for (final e in raw) {
        final s = e?.toString().trim() ?? '';
        if (s.isNotEmpty) items.add(s);
      }
    } else if (raw is String) {
      for (final line in raw.split(RegExp(r'\r?\n'))) {
        final s = line.trim();
        if (s.isNotEmpty) items.add(s);
      }
    }
    return items.take(6).toList();
  }

  /// Withdrawal FX rate between TRY and USD (`42.0`).
  /// Because TR (`3.00 TL/coin`) and Global (`$0.25/coin`) coin prices are decoupled,
  /// FX conversion ALWAYS uses `usdToTlRate` directly rather than dividing coin prices.
  double get effectiveUsdToTlRate => usdToTlRate;

  double get netCoinPayoutTL => coinPayoutTL * (1.0 - withdrawalTaxRate);
  double get netCoinPayoutUSD => coinPayoutUSD * (1.0 - withdrawalTaxRate);

  double authorEarnedCoinsForChapter(
    int chapterCoins, {
    bool isFoundingAuthor = false,
  }) {
    final share = isFoundingAuthor ? foundingAuthorShare : authorShare;
    return ((chapterCoins * share) * 100).roundToDouble() / 100;
  }

  double authorNetTLForChapter(
    int chapterCoins, {
    bool isFoundingAuthor = false,
  }) {
    final unit = isFoundingAuthor ? foundingPayoutTL : coinPayoutTL;
    return chapterCoins * unit * (1.0 - withdrawalTaxRate);
  }

  double authorNetUSDForChapter(
    int chapterCoins, {
    bool isFoundingAuthor = false,
  }) {
    final unit = isFoundingAuthor ? foundingPayoutUSD : coinPayoutUSD;
    return chapterCoins * unit * (1.0 - withdrawalTaxRate);
  }

  /// Exact pre-v3 locked net balance in TL (`max(0, earnedCoins - v3EarnedCoins) * 1.00 + subscriptionRevenue`).
  double computeLegacyNetTL(Map<String, dynamic> stats) {
    final double totalEarnedCoins =
        ((stats['earnedCoins'] as num?)?.toDouble() ?? 0.0)
            .clamp(0.0, double.infinity);
    final double v3EarnedCoins =
        ((stats['v3EarnedCoins'] as num?)?.toDouble() ?? 0.0)
            .clamp(0.0, double.infinity);
    final double legacyCoins =
        (((totalEarnedCoins - v3EarnedCoins) * 100).roundToDouble() / 100)
            .clamp(0.0, double.infinity);
    final double legacySubNetTL =
        ((stats['subscriptionRevenue'] as num?)?.toDouble() ?? 0.0)
            .clamp(0.0, double.infinity);
    return (((legacyCoins * legacyCoinNetTL) + legacySubNetTL) * 100)
            .roundToDouble() /
        100;
  }

  /// Exact v3 lifetime net withdrawable earnings in TL matching `functions/economy.js#computeAuthorTotalNetTL`.
  double computeAuthorTotalNetTL(Map<String, dynamic> stats) {
    final double legacyNetTL = computeLegacyNetTL(stats);
    final double v3NetTL =
        ((stats['v3NetEarnedTL'] as num?)?.toDouble() ?? 0.0)
            .clamp(0.0, double.infinity);
    return (((legacyNetTL + v3NetTL) * (1.0 - withdrawalTaxRate)) * 100)
            .roundToDouble() /
        100;
  }

  /// Worst-case net cash received per 1 coin in TR (cheapest package + 20% KDV + 15% Small Business Store fee).
  double get worstCaseNetStoreReceiptTL => (cheapestPackageCoinTL / 1.20) * 0.85;

  /// Platform net profit per 1 paid coin spent by standard author under worst-case store fee + KDV.
  double get worstCaseMarginPerPaidCoinTL =>
      worstCaseNetStoreReceiptTL - netCoinPayoutTL;

  bool get isLossProof => worstCaseMarginPerPaidCoinTL > 0.01;
}

class EconomyConfigService {
  static EconomyConfig _current = EconomyConfig.defaults;
  static EconomyConfig get current => _current;

  static Future<EconomyConfig> load() async {
    try {
      final snap = await FirebaseFirestore.instance
          .collection('app_config')
          .doc('economy')
          .get()
          .timeout(const Duration(seconds: 4));
      if (snap.exists && snap.data() != null) {
        _current = EconomyConfig.fromMap(snap.data());
      }
    } catch (_) {}
    return _current;
  }

  static Stream<EconomyConfig> stream() {
    return FirebaseFirestore.instance
        .collection('app_config')
        .doc('economy')
        .snapshots()
        .map((snap) {
      if (snap.exists && snap.data() != null) {
        _current = EconomyConfig.fromMap(snap.data());
      }
      return _current;
    });
  }

  /// Total spendable coins for a reader (`codexCoins` purchased + `bonusCoins` ad/PRO bonus).
  static int totalSpendableCoins(Map<String, dynamic>? userData) {
    if (userData == null) return 0;
    final paid = (userData['codexCoins'] as num?)?.toInt() ?? 0;
    final bonus = (userData['bonusCoins'] as num?)?.toInt() ?? 0;
    return (paid > 0 ? paid : 0) + (bonus > 0 ? bonus : 0);
  }
}
