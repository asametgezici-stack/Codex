import 'package:flutter/foundation.dart';

class AdHelper {
  static const _androidProductionBannerId =
      'ca-app-pub-4348464336484193/8200862488';
  static const _androidProductionInterstitialId =
      'ca-app-pub-4348464336484193/6478563180';

  static const _iosProductionBannerId =
      'ca-app-pub-4348464336484193/9631637847';
  static const _iosProductionInterstitialId =
      'ca-app-pub-4348464336484193/9440066157';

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
    required String androidProductionId,
    required String iosProductionId,
  }) {
    if (kIsWeb) return '';
    if (defaultTargetPlatform == TargetPlatform.android) {
      return kDebugMode ? androidTestId : androidProductionId;
    }
    if (defaultTargetPlatform == TargetPlatform.iOS) {
      return kDebugMode ? iosTestId : iosProductionId;
    }
    return '';
  }

  static String get _bannerId => _platformUnitId(
        androidTestId: _androidTestBannerId,
        iosTestId: _iosTestBannerId,
        androidProductionId: _androidProductionBannerId,
        iosProductionId: _iosProductionBannerId,
      );

  static String get _interstitialId => _platformUnitId(
        androidTestId: _androidTestInterstitialId,
        iosTestId: _iosTestInterstitialId,
        androidProductionId: _androidProductionInterstitialId,
        iosProductionId: _iosProductionInterstitialId,
      );

  static String get munakasaFeedBannerId => _bannerId;
  static String get readingScreenBannerId => _bannerId;
  static String get storyDetailBannerId => _bannerId;
  static String get readingScreenInterstitialId => _interstitialId;
  static String get bannerAdUnitId => _bannerId;
  static String get interstitialAdUnitId => _interstitialId;

  /// Invokes [onReady] once [sdkReady] becomes true, returning a disposer
  /// callback to cancel the pending listener if the caller unmounts early.
  static VoidCallback? runWhenSdkReady(
    ValueNotifier<bool> sdkReady,
    VoidCallback onReady,
  ) {
    if (sdkReady.value) {
      onReady();
      return null;
    }
    late final VoidCallback listener;
    listener = () {
      if (!sdkReady.value) return;
      sdkReady.removeListener(listener);
      onReady();
    };
    sdkReady.addListener(listener);
    return () => sdkReady.removeListener(listener);
  }
}
