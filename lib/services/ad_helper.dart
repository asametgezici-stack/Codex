import 'package:flutter/foundation.dart';

class AdHelper {
  static const _productionBannerId = 'ca-app-pub-4348464336484193/8200862488';
  static const _productionInterstitialId =
      'ca-app-pub-4348464336484193/6478563180';

  static const _androidTestBannerId =
      'ca-app-pub-3940256099942544/6300978111';
  static const _iosTestBannerId =
      'ca-app-pub-3940256099942544/2934735716';
  static const _androidTestInterstitialId =
      'ca-app-pub-3940256099942544/1033173712';
  static const _iosTestInterstitialId =
      'ca-app-pub-3940256099942544/4411468910';

  static String _platformUnitId({
    required String androidTestId,
    required String iosTestId,
    required String productionId,
  }) {
    if (kIsWeb) return '';
    if (defaultTargetPlatform == TargetPlatform.android) {
      return kDebugMode ? androidTestId : productionId;
    }
    if (defaultTargetPlatform == TargetPlatform.iOS) {
      return kDebugMode ? iosTestId : productionId;
    }
    return '';
  }

  static String get munakasaFeedBannerId => _platformUnitId(
        androidTestId: _androidTestBannerId,
        iosTestId: _iosTestBannerId,
        productionId: _productionBannerId,
      );

  static String get readingScreenBannerId => _platformUnitId(
        androidTestId: _androidTestBannerId,
        iosTestId: _iosTestBannerId,
        productionId: _productionBannerId,
      );

  static String get storyDetailBannerId => _platformUnitId(
        androidTestId: _androidTestBannerId,
        iosTestId: _iosTestBannerId,
        productionId: _productionBannerId,
      );

  static String get readingScreenInterstitialId => _platformUnitId(
        androidTestId: _androidTestInterstitialId,
        iosTestId: _iosTestInterstitialId,
        productionId: _productionInterstitialId,
      );

  static String get bannerAdUnitId => readingScreenBannerId;
  static String get interstitialAdUnitId => readingScreenInterstitialId;
}
