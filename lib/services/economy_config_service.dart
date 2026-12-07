import 'package:cloud_firestore/cloud_firestore.dart';

/// Single-source-of-truth Codex Coin Economy Config (Seçenek A).
/// Mirrors `functions/economy.js` and `website/src/lib/economy-config.ts`.
class EconomyConfig {
  final double baseCoinPriceTL;
  final double baseCoinPriceUSD;
  final double cheapestPackageCoinTL;
  final double cheapestPackageCoinUSD;
  final double authorShare;
  final double bonusAuthorShare;
  final double coinPayoutTL;
  final double coinPayoutUSD;
  final double usdToTlRate;
  final double withdrawalTaxRate;
  final double minWithdrawTL;
  final double minWithdrawUSD;
  final int minChapterPrice;
  final int maxChapterPrice;
  final int minWriterSubCoins;
  final double maxWriterSubTL;
  final int maxWriterSubCoins;

  const EconomyConfig({
    this.baseCoinPriceTL = 2.0,
    this.baseCoinPriceUSD = 0.05,
    this.cheapestPackageCoinTL = 1.70,
    this.cheapestPackageCoinUSD = 0.0425,
    this.authorShare = 0.70,
    this.bonusAuthorShare = 0.10,
    this.coinPayoutTL = 1.0,
    this.coinPayoutUSD = 0.025,
    this.usdToTlRate = 40.0,
    this.withdrawalTaxRate = 0.0,
    this.minWithdrawTL = 200.0,
    this.minWithdrawUSD = 25.0,
    this.minChapterPrice = 1,
    this.maxChapterPrice = 100,
    this.minWriterSubCoins = 5,
    this.maxWriterSubTL = 150.0,
    this.maxWriterSubCoins = 75,
  });

  static const EconomyConfig defaults = EconomyConfig();

  factory EconomyConfig.fromMap(Map<String, dynamic>? data) {
    if (data == null) return defaults;
    double readDouble(String k, double fb, double min, double max) {
      final raw = data[k];
      if (raw is num && raw.isFinite) {
        return raw.toDouble().clamp(min, max);
      }
      return fb;
    }

    int readInt(String k, int fb, int min, int max) {
      final raw = data[k];
      if (raw is num && raw.isFinite) {
        return raw.round().clamp(min, max);
      }
      return fb;
    }

    return EconomyConfig(
      baseCoinPriceTL: readDouble('baseCoinPriceTL', 2.0, 0.25, 100.0),
      baseCoinPriceUSD: readDouble('baseCoinPriceUSD', 0.05, 0.01, 10.0),
      cheapestPackageCoinTL: readDouble('cheapestPackageCoinTL', 1.70, 0.20, 100.0),
      cheapestPackageCoinUSD: readDouble('cheapestPackageCoinUSD', 0.0425, 0.005, 10.0),
      authorShare: readDouble('authorShare', 0.70, 0.10, 0.90),
      bonusAuthorShare: readDouble('bonusAuthorShare', 0.10, 0.0, 0.50),
      coinPayoutTL: readDouble('coinPayoutTL', 1.0, 0.05, 50.0),
      coinPayoutUSD: readDouble('coinPayoutUSD', 0.025, 0.001, 5.0),
      usdToTlRate: readDouble('usdToTlRate', 40.0, 1.0, 500.0),
      withdrawalTaxRate: readDouble('withdrawalTaxRate', 0.0, 0.0, 0.40),
      minWithdrawTL: readDouble('minWithdrawTL', 200.0, 20.0, 50000.0),
      minWithdrawUSD: readDouble('minWithdrawUSD', 25.0, 5.0, 5000.0),
      minChapterPrice: readInt('minChapterPrice', 1, 1, 50),
      maxChapterPrice: readInt('maxChapterPrice', 100, 5, 1000),
      minWriterSubCoins: readInt('minWriterSubCoins', 5, 1, 50),
      maxWriterSubTL: readDouble('maxWriterSubTL', 150.0, 20.0, 1000.0),
      maxWriterSubCoins: readInt('maxWriterSubCoins', 75, 5, 500),
    );
  }

  /// Anti-abuse writer monthly subscription cap: max `150 TL` equivalent (`75` Coins at 2 TL/coin),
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

  double get effectiveUsdToTlRate =>
      coinPayoutUSD > 0 ? (coinPayoutTL / coinPayoutUSD) : usdToTlRate;

  double get netCoinPayoutTL => coinPayoutTL * (1.0 - withdrawalTaxRate);
  double get netCoinPayoutUSD => coinPayoutUSD * (1.0 - withdrawalTaxRate);

  double authorEarnedCoinsForChapter(int chapterCoins) =>
      ((chapterCoins * authorShare) * 100).roundToDouble() / 100;

  double authorNetTLForChapter(int chapterCoins) =>
      authorEarnedCoinsForChapter(chapterCoins) * netCoinPayoutTL;

  double authorNetUSDForChapter(int chapterCoins) =>
      authorEarnedCoinsForChapter(chapterCoins) * netCoinPayoutUSD;

  /// Worst-case net cash received per 1 coin in TR (cheapest package + 20% KDV + 30% store fee).
  double get worstCaseNetStoreReceiptTL => (cheapestPackageCoinTL / 1.20) * 0.70;

  /// Platform net profit per 1 paid coin spent under worst-case store fee + KDV.
  double get worstCaseMarginPerPaidCoinTL =>
      worstCaseNetStoreReceiptTL - (authorShare * netCoinPayoutTL);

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
