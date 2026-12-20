import 'dart:async';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:shimmer/shimmer.dart';
import '../main.dart' show adSdkReady;
import '../providers/premium_provider.dart';
import '../services/ad_helper.dart';
import '../services/app_config_service.dart';
import '../theme/mobile_folio_theme.dart';

class BannerAdWidget extends ConsumerStatefulWidget {
  final String adUnitId;
  final AdSize size;
  final bool isAdaptive;
  final BannerAd? preloadedAd;
  final EdgeInsetsGeometry margin;
  final bool useBentoFrame;
  final String bentoLabel;
  final EdgeInsetsGeometry bentoPadding;

  const BannerAdWidget({
    super.key,
    required this.adUnitId,
    this.size = AdSize.banner,
    this.isAdaptive = false,
    this.preloadedAd,
    this.margin = const EdgeInsets.symmetric(vertical: 12.0),
    this.useBentoFrame = true,
    this.bentoLabel = '',
    this.bentoPadding = const EdgeInsets.fromLTRB(12, 10, 12, 12),
  });

  @override
  ConsumerState<BannerAdWidget> createState() => _BannerAdWidgetState();
}

class _BannerAdWidgetState extends ConsumerState<BannerAdWidget> {
  static const int _maxRetries = 2;

  BannerAd? _bannerAd;
  bool _isAdLoaded = false;
  bool _isAdLoading = false;
  bool _hasFailed = false;
  int _retryCount = 0;
  AdSize? _adaptiveSize;
  VoidCallback? _cancelSdkListener;
  Timer? _retryTimer;
  ProviderSubscription<PremiumState>? _premiumSubscription;
  bool _isTickerActive = true;

  @override
  void initState() {
    super.initState();
    _premiumSubscription = ref.listenManual<PremiumState>(
      premiumProvider,
      (previous, next) {
        if (!mounted) return;
        if (next.isAdFree) {
          _resetLoadedAdState(resetFailure: false);
          setState(() {});
          return;
        }
        if (previous?.isAdFree == true && !next.isAdFree) {
          _resetLoadedAdState(resetFailure: true);
        }
        if (!next.isLoading &&
            widget.preloadedAd == null &&
            !_isAdLoading &&
            !_isAdLoaded &&
            !_hasFailed &&
            _cancelSdkListener == null &&
            _canLoadAds()) {
          _tryLoadAd();
        }
      },
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _isTickerActive = TickerMode.of(context);
    if (widget.preloadedAd != null) return;
    if (!_isTickerActive) return;
    if (!_isAdLoading &&
        !_isAdLoaded &&
        !_hasFailed &&
        _cancelSdkListener == null &&
        _canLoadAds()) {
      _tryLoadAd();
    }
  }

  @override
  void didUpdateWidget(covariant BannerAdWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    final configChanged = oldWidget.adUnitId != widget.adUnitId ||
        oldWidget.size != widget.size ||
        oldWidget.isAdaptive != widget.isAdaptive ||
        oldWidget.preloadedAd != widget.preloadedAd;
    if (!configChanged) return;

    _resetLoadedAdState(resetFailure: true);
    if (widget.preloadedAd == null && _canLoadAds()) {
      _tryLoadAd();
    }
  }

  bool _canLoadAds() {
    if (kIsWeb ||
        !_isTickerActive ||
        widget.preloadedAd != null ||
        widget.adUnitId.isEmpty ||
        !AppConfig.adsEnabled) {
      return false;
    }
    final premiumState = ref.read(premiumProvider);
    return !premiumState.isLoading && !premiumState.isAdFree;
  }

  void _resetLoadedAdState({required bool resetFailure}) {
    _cancelSdkListener?.call();
    _cancelSdkListener = null;
    _retryTimer?.cancel();
    _retryTimer = null;
    _bannerAd?.dispose();
    _bannerAd = null;
    _isAdLoaded = false;
    _isAdLoading = false;
    if (resetFailure) {
      _retryCount = 0;
      _hasFailed = false;
      _adaptiveSize = null;
    }
  }

  void _startLoad() {
    if (!mounted || _isAdLoading || _isAdLoaded || !_canLoadAds()) return;
    if (widget.isAdaptive) {
      _loadAdaptiveAd();
    } else {
      _loadAd();
    }
  }

  void _tryLoadAd() {
    if (!_canLoadAds()) return;
    _cancelSdkListener?.call();
    _cancelSdkListener = AdHelper.runWhenSdkReady(adSdkReady, () {
      _cancelSdkListener = null;
      _startLoad();
    });
  }

  @override
  void dispose() {
    _premiumSubscription?.close();
    _premiumSubscription = null;
    _resetLoadedAdState(resetFailure: false);
    super.dispose();
  }

  void _handleLoadFailure(Ad ad, LoadAdError err, String label) {
    ad.dispose();
    if (_bannerAd == ad) {
      _bannerAd = null;
    }
    _isAdLoading = false;
    AdHelper.recordAdFailure(
      placement: label,
      adUnitId: widget.adUnitId,
      code: err.code,
      message: err.message,
      domain: err.domain,
    );

    if (mounted && !_isAdLoaded && _retryCount < _maxRetries && _canLoadAds()) {
      _retryCount++;
      final delay = Duration(seconds: 8 * _retryCount);
      _retryTimer?.cancel();
      _retryTimer = Timer(delay, _startLoad);
      return;
    }

    if (mounted && !_hasFailed) {
      setState(() {
        _hasFailed = true;
      });
    }
  }

  void _loadAd() {
    if (!_canLoadAds() || _isAdLoading) return;
    _isAdLoading = true;

    _bannerAd = BannerAd(
      adUnitId: widget.adUnitId,
      request: const AdRequest(),
      size: widget.size,
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          if (!mounted || !_canLoadAds()) {
            ad.dispose();
            if (_bannerAd == ad) _bannerAd = null;
            _isAdLoading = false;
            return;
          }
          setState(() {
            _isAdLoaded = true;
            _isAdLoading = false;
            _hasFailed = false;
          });
        },
        onAdFailedToLoad: (ad, err) =>
            _handleLoadFailure(ad, err, 'BannerAd'),
      ),
    )..load();
  }

  Future<void> _loadAdaptiveAd() async {
    if (!_canLoadAds() || _isAdLoading) return;
    _isAdLoading = true;

    try {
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

      if (!mounted || !_canLoadAds()) {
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
            if (!mounted || !_canLoadAds()) {
              ad.dispose();
              if (_bannerAd == ad) _bannerAd = null;
              _isAdLoading = false;
              return;
            }
            setState(() {
              _isAdLoaded = true;
              _isAdLoading = false;
              _hasFailed = false;
            });
          },
          onAdFailedToLoad: (ad, err) =>
              _handleLoadFailure(ad, err, 'AdaptiveBannerAd'),
        ),
      )..load();
    } catch (e) {
      _isAdLoading = false;
      AdHelper.recordAdFailure(
        placement: 'AdaptiveBannerAd',
        adUnitId: widget.adUnitId,
        code: -1,
        message: e.toString(),
      );
      if (mounted) {
        setState(() {
          _hasFailed = true;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (kIsWeb || !AppConfig.adsEnabled) return const SizedBox.shrink();

    final premiumState = ref.watch(premiumProvider);
    if (premiumState.isLoading || premiumState.isAdFree) {
      return const SizedBox.shrink();
    }

    if (widget.preloadedAd != null) {
      return _wrapBentoFrame(
        context: context,
        contentWidth: widget.preloadedAd!.size.width.toDouble(),
        contentHeight: widget.preloadedAd!.size.height.toDouble(),
        child: RepaintBoundary(
          child: SizedBox(
            width: widget.preloadedAd!.size.width.toDouble(),
            height: widget.preloadedAd!.size.height.toDouble(),
            child: ExcludeFocus(
              child: Focus(
                canRequestFocus: false,
                descendantsAreFocusable: false,
                skipTraversal: true,
                child: AdWidget(ad: widget.preloadedAd!),
              ),
            ),
          ),
        ),
      );
    }

    if (_isAdLoaded && _bannerAd != null) {
      return _wrapBentoFrame(
        context: context,
        contentWidth: _bannerAd!.size.width.toDouble(),
        contentHeight: _bannerAd!.size.height.toDouble(),
        child: RepaintBoundary(
          child: SizedBox(
            width: _bannerAd!.size.width.toDouble(),
            height: _bannerAd!.size.height.toDouble(),
            child: ExcludeFocus(
              child: Focus(
                canRequestFocus: false,
                descendantsAreFocusable: false,
                skipTraversal: true,
                child: AdWidget(ad: _bannerAd!),
              ),
            ),
          ),
        ),
      );
    }

    if (_hasFailed || widget.adUnitId.isEmpty) {
      return const SizedBox.shrink();
    }

    final double reservedHeight = widget.isAdaptive
        ? (_adaptiveSize?.height.toDouble() ?? 60.0)
        : (widget.size.height.toDouble() > 0
            ? widget.size.height.toDouble()
            : 50.0);
    final double? reservedWidth = widget.isAdaptive
        ? _adaptiveSize?.width.toDouble()
        : (widget.size.width.toDouble() > 0
            ? widget.size.width.toDouble()
            : null);

    // Zero-layout-shift reservation while SDK or ad creative loads.
    final t = context.folio;
    return _wrapBentoFrame(
      context: context,
      contentWidth: reservedWidth ?? double.infinity,
      contentHeight: reservedHeight,
      child: Shimmer.fromColors(
        baseColor: t.surfaceElevated,
        highlightColor: t.surfaceCard,
        child: Container(
          width: double.infinity,
          height: reservedHeight,
          decoration: BoxDecoration(
            color: t.surfaceElevated,
            borderRadius: BorderRadius.circular(FolioMetrics.innerRadius),
          ),
        ),
      ),
    );
  }

  Widget _wrapBentoFrame({
    required BuildContext context,
    required double contentWidth,
    required double contentHeight,
    required Widget child,
  }) {
    if (!widget.useBentoFrame) {
      return Center(
        child: AnimatedSize(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOutCubic,
          child: Container(
            margin: widget.margin,
            width: contentWidth.isFinite ? contentWidth : null,
            height: contentHeight,
            alignment: Alignment.center,
            child: child,
          ),
        ),
      );
    }

    final t = context.folio;
    return Padding(
      padding: widget.margin,
      child: AnimatedSize(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        child: Container(
          width: double.infinity,
          padding: widget.bentoPadding,
          decoration: BoxDecoration(
            color: t.surfaceCard,
            borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
            border: Border.all(
              color: t.borderSubtle,
              width: FolioMetrics.hairline,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Container(
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: t.petrolTeal,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'CODEX',
                    style: FolioTypography.mono(
                      color: t.inkMuted,
                      fontSize: 9.5,
                      letterSpacing: 0.7,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: t.surfaceElevated,
                      borderRadius:
                          BorderRadius.circular(FolioMetrics.innerRadius),
                      border: Border.all(
                        color: t.borderSubtle,
                        width: FolioMetrics.hairline,
                      ),
                    ),
                    child: Text(
                      widget.bentoLabel.isNotEmpty
                          ? widget.bentoLabel
                          : (Localizations.maybeLocaleOf(context)?.languageCode ==
                                  'tr'
                              ? 'SPONSORLU'
                              : 'SPONSORED'),
                      style: FolioTypography.mono(
                        color: t.inkSecondary,
                        fontSize: 9,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(FolioMetrics.innerRadius),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: contentHeight,
                      maxWidth: contentWidth.isFinite
                          ? contentWidth
                          : double.infinity,
                    ),
                    child: child,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
