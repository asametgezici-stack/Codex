import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import '../services/ad_helper.dart';
import '../main.dart' show adSdkReady;

class NativeAdWidget extends StatefulWidget {
  const NativeAdWidget({super.key});

  @override
  State<NativeAdWidget> createState() => _NativeAdWidgetState();
}

class _NativeAdWidgetState extends State<NativeAdWidget> {
  NativeAd? _nativeAd;
  bool _isAdLoaded = false;
  VoidCallback? _adSdkListener;

  @override
  void initState() {
    super.initState();
    _tryLoadAd();
  }

  @override
  void dispose() {
    // Remove SDK listener if still active
    if (_adSdkListener != null) {
      adSdkReady.removeListener(_adSdkListener!);
    }
    // Fix: Remove ad from widget tree BEFORE disposing to avoid
    // "WebView.destroy() called while WebView is still attached" warning
    final ad = _nativeAd;
    _nativeAd = null;
    _isAdLoaded = false;
    if (ad != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ad.dispose();
      });
    }
    super.dispose();
  }

  void _tryLoadAd() {
    if (kIsWeb) return;
    if (adSdkReady.value) {
      _loadAd();
    } else {
      // SDK not ready yet — listen for it
      _adSdkListener = () {
        if (adSdkReady.value && mounted) {
          adSdkReady.removeListener(_adSdkListener!);
          _adSdkListener = null;
          _loadAd();
        }
      };
      adSdkReady.addListener(_adSdkListener!);
    }
  }

  void _loadAd() {
    if (kIsWeb) return;

    _nativeAd = NativeAd(
      adUnitId: AdHelper.munakasaFeedBannerId,
      factoryId: 'listTile',
      request: const AdRequest(),
      listener: NativeAdListener(
        onAdLoaded: (ad) {
          if (mounted) {
            setState(() {
              _isAdLoaded = true;
            });
          }
        },
        onAdFailedToLoad: (ad, error) {
          ad.dispose();
          debugPrint('NativeAd failed to load: $error');
        },
      ),
    )..load();
  }

  @override
  Widget build(BuildContext context) {
    if (kIsWeb) return const SizedBox.shrink();

    if (_isAdLoaded && _nativeAd != null) {
      return Container(
        height: 100,
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.withOpacity(0.2)),
        ),
        child: AdWidget(ad: _nativeAd!),
      );
    }

    return Container(
      height: 100,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.grey.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Center(
          child: Icon(Icons.ads_click, color: Colors.grey, size: 20)),
    );
  }
}
