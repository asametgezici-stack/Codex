import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/premium_provider.dart';
import '../services/ad_helper.dart';
import '../main.dart' show adSdkReady;

class BannerAdWidget extends ConsumerStatefulWidget {
  final String adUnitId;
  final AdSize size;
  final bool isAdaptive;
  final BannerAd? preloadedAd;

  const BannerAdWidget({
    super.key,
    required this.adUnitId,
    this.size = AdSize.banner,
    this.isAdaptive = false,
    this.preloadedAd,
  });
  @override
  ConsumerState<BannerAdWidget> createState() => _BannerAdWidgetState();
}

class _BannerAdWidgetState extends ConsumerState<BannerAdWidget> {
  static const int _maxRetries = 2;

  BannerAd? _bannerAd;
  bool _isAdLoaded = false;
  bool _isAdLoading = false;
  int _retryCount = 0;
  AdSize? _adaptiveSize;
  VoidCallback? _cancelSdkListener;
  Timer? _retryTimer;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (widget.preloadedAd != null) return;
    if (!_isAdLoading && !_isAdLoaded && _cancelSdkListener == null) {
      _tryLoadAd();
    }
  }

  void _startLoad() {
    if (!mounted || _isAdLoading || _isAdLoaded) return;
    if (widget.isAdaptive) {
      _loadAdaptiveAd();
    } else {
      _loadAd();
    }
  }

  void _tryLoadAd() {
    _cancelSdkListener?.call();
    _cancelSdkListener = AdHelper.runWhenSdkReady(adSdkReady, () {
      _cancelSdkListener = null;
      _startLoad();
    });
  }

  @override
  void dispose() {
    _cancelSdkListener?.call();
    _cancelSdkListener = null;
    _retryTimer?.cancel();
    _bannerAd?.dispose();
    super.dispose();
  }

  void _handleLoadFailure(Ad ad, LoadAdError err, String label) {
    ad.dispose();
    if (_bannerAd == ad) {
      _bannerAd = null;
    }
    _isAdLoading = false;
    debugPrint('$label failed to load: $err');
    if (mounted && !_isAdLoaded && _retryCount < _maxRetries) {
      _retryCount++;
      final delay = Duration(seconds: 8 * _retryCount);
      _retryTimer?.cancel();
      _retryTimer = Timer(delay, _startLoad);
    }
  }

  void _loadAd() {
    if (kIsWeb || _isAdLoading) return;
    _isAdLoading = true;

    _bannerAd = BannerAd(
      adUnitId: widget.adUnitId,
      request: const AdRequest(),
      size: widget.size,
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          if (mounted) {
            setState(() {
              _isAdLoaded = true;
              _isAdLoading = false;
            });
          }
        },
        onAdFailedToLoad: (ad, err) =>
            _handleLoadFailure(ad, err, 'BannerAd'),
      ),
    )..load();
  }

  Future<void> _loadAdaptiveAd() async {
    if (kIsWeb || _isAdLoading) return;
    _isAdLoading = true;

    try {
      // Get adaptive size safely after dependencies change
      final width = MediaQuery.of(context).size.width.truncate();
      if (width <= 0) {
        _isAdLoading = false;
        _loadAd();
        return;
      }
      final AdSize? size =
          await AdSize.getCurrentOrientationAnchoredAdaptiveBannerAdSize(width);

      if (size == null) {
        _isAdLoading = false;
        _loadAd();
        return;
      }

      if (!mounted) {
        _isAdLoading = false;
        return;
      }

      setState(() {
        _adaptiveSize = size;
      });

      _bannerAd = BannerAd(
        adUnitId: widget.adUnitId,
        request: const AdRequest(),
        size: size,
        listener: BannerAdListener(
          onAdLoaded: (ad) {
            if (mounted) {
              setState(() {
                _isAdLoaded = true;
                _isAdLoading = false;
              });
            }
          },
          onAdFailedToLoad: (ad, err) =>
              _handleLoadFailure(ad, err, 'Adaptive BannerAd'),
        ),
      )..load();
    } catch (e) {
      _isAdLoading = false;
      debugPrint('Error loading adaptive ad: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    if (kIsWeb) return const SizedBox.shrink();

    final premiumState = ref.watch(premiumProvider);
    if (premiumState.isActive) {
      return const SizedBox.shrink();
    }

    if (widget.preloadedAd != null) {
      return Center(
        child: RepaintBoundary(
          child: Container(
            margin: const EdgeInsets.symmetric(vertical: 12.0),
            width: widget.preloadedAd!.size.width.toDouble(),
            height: widget.preloadedAd!.size.height.toDouble(),
            child: AdWidget(ad: widget.preloadedAd!),
          ),
        ),
      );
    }

    if (_isAdLoaded && _bannerAd != null) {
      return Center(
        child: RepaintBoundary(
          child: Container(
            margin: const EdgeInsets.symmetric(vertical: 12.0),
            width: _bannerAd!.size.width.toDouble(),
            height: _bannerAd!.size.height.toDouble(),
            child: AdWidget(ad: _bannerAd!),
          ),
        ),
      );
    } else {
      double height = widget.isAdaptive
          ? (_adaptiveSize?.height.toDouble() ?? 60.0)
          : (widget.size.height.toDouble() > 0 ? widget.size.height.toDouble() : 50.0);
      
      return Container(
        height: height,
        width: double.infinity,
        margin: const EdgeInsets.symmetric(vertical: 12.0),
        alignment: Alignment.center,
        child: const SizedBox.shrink(), // Placeholder while loading
      );
    }
  }
}
