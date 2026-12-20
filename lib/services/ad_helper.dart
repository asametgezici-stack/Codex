import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class AdHelper {
  static const String _testDeviceIdsDefine = String.fromEnvironment(
    'ADMOB_TEST_DEVICE_IDS',
  );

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
  static const _androidTestRewardedId =
      'ca-app-pub-3940256099942544/5224354917';
  static const _iosTestRewardedId =
      'ca-app-pub-3940256099942544/1712485313';
  static const _androidProductionRewardedId = String.fromEnvironment(
    'ADMOB_ANDROID_REWARDED_ID',
    defaultValue: 'ca-app-pub-4348464336484193/6478563180',
  );
  static const _iosProductionRewardedId = String.fromEnvironment(
    'ADMOB_IOS_REWARDED_ID',
    defaultValue: 'ca-app-pub-4348464336484193/9440066157',
  );

  /// Applies optional QA test device IDs supplied via `--dart-define=ADMOB_TEST_DEVICE_IDS=id1,id2`.
  static Future<void> configureRequestConfiguration() async {
    if (kIsWeb || _testDeviceIdsDefine.trim().isEmpty) return;
    final ids = _testDeviceIdsDefine
        .split(',')
        .map((id) => id.trim())
        .where((id) => id.isNotEmpty)
        .toList();
    if (ids.isEmpty) return;

    try {
      await MobileAds.instance.updateRequestConfiguration(
        RequestConfiguration(testDeviceIds: ids),
      );
      debugPrint('AdMob testDeviceIds configured (${ids.length}).');
    } catch (e) {
      debugPrint('AdMob testDeviceIds configuration error: $e');
    }
  }

  /// Logs structured ad diagnostics and forwards failure telemetry to Firebase Analytics.
  static void recordAdFailure({
    required String placement,
    required String adUnitId,
    required int code,
    required String message,
    String? domain,
  }) {
    debugPrint(
      '[AdMob:$placement] failed (unit=$adUnitId, code=$code, domain=$domain): $message',
    );
    try {
      FirebaseAnalytics.instance
          .logEvent(
            name: 'ad_load_failed',
            parameters: {
              'placement': placement,
              'ad_unit_id': adUnitId,
              'error_code': code,
              'error_domain': domain ?? 'unknown',
              'error_message': message.length > 100
                  ? message.substring(0, 100)
                  : message,
            },
          )
          .catchError((_) {});
    } catch (_) {
      // Skip telemetry silently if Firebase hasn't initialized.
    }
  }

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

  static String get _rewardedId => _platformUnitId(
        androidTestId: _androidTestRewardedId,
        iosTestId: _iosTestRewardedId,
        androidProductionId: _androidProductionRewardedId,
        iosProductionId: _iosProductionRewardedId,
      );

  static String get munakasaFeedBannerId => _bannerId;
  static String get readingScreenBannerId => _bannerId;
  static String get storyDetailBannerId => _bannerId;
  static String get readingScreenInterstitialId => _interstitialId;
  static String get bannerAdUnitId => _bannerId;
  static String get interstitialAdUnitId => _interstitialId;
  static String get rewardedAdUnitId => _rewardedId;

  /// Loads a rewarded ad safely with telemetry logging on failure.
  static Future<void> loadRewardedAd({
    required void Function(RewardedAd ad) onLoaded,
    void Function(LoadAdError error)? onFailed,
  }) async {
    final unitId = rewardedAdUnitId;
    if (kIsWeb || unitId.isEmpty) return;
    await RewardedAd.load(
      adUnitId: unitId,
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: onLoaded,
        onAdFailedToLoad: (error) {
          recordAdFailure(
            placement: 'rewarded',
            adUnitId: unitId,
            code: error.code,
            message: error.message,
            domain: error.domain,
          );
          onFailed?.call(error);
        },
      ),
    );
  }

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
