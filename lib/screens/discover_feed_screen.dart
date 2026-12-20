import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/story_teaser.dart';
import 'discover_feed_item.dart';
import 'create_teaser_screen.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../widgets/banner_ad_widget.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/skeleton/skeleton_loaders.dart';
import '../services/ad_helper.dart';
import '../services/app_config_service.dart';
import '../services/reading_habit_service.dart';
import '../services/recommendation_engine.dart';
import '../providers/premium_provider.dart';
import '../theme/mobile_folio_theme.dart';
import '../../main.dart' show adSdkReady;

class DiscoverFeedScreen extends ConsumerStatefulWidget {
  const DiscoverFeedScreen({super.key});

  @override
  ConsumerState<DiscoverFeedScreen> createState() => _DiscoverFeedScreenState();
}

class _DiscoverFeedScreenState extends ConsumerState<DiscoverFeedScreen> {
  final PageController _pageController = PageController();
  List<StoryTeaser> _teasers = [];
  bool _isLoading = true;
  bool _hasError = false;
  bool _hasMore = true;
  DocumentSnapshot? _lastDoc;
  final Map<int, BannerAd> _preloadedAds = {};
  final Set<int> _loadingAdIndices = {};
  VoidCallback? _cancelAdSdkListener;
  ProviderSubscription<PremiumState>? _premiumSubscription;

  bool get _canServeDiscoverAds {
    if (kIsWeb || !AppConfig.adsEnabled) return false;
    final p = ref.read(premiumProvider);
    return !p.isLoading && !p.isAdFree;
  }

  void _disposeAllPreloadedAds() {
    _cancelAdSdkListener?.call();
    _cancelAdSdkListener = null;
    for (var ad in _preloadedAds.values) {
      ad.dispose();
    }
    _preloadedAds.clear();
    _loadingAdIndices.clear();
  }

  @override
  void initState() {
    super.initState();
    _fetchTeasers();
    _premiumSubscription = ref.listenManual<PremiumState>(
      premiumProvider,
      (previous, next) {
        if (!mounted) return;
        if (next.isAdFree) {
          _disposeAllPreloadedAds();
          setState(() {});
        } else if (!next.isLoading && _canServeDiscoverAds) {
          _cancelAdSdkListener?.call();
          _cancelAdSdkListener = AdHelper.runWhenSdkReady(adSdkReady, () {
            _cancelAdSdkListener = null;
            if (mounted && _canServeDiscoverAds) _preloadAdForIndex(2);
          });
          setState(() {});
        }
      },
    );
    if (_canServeDiscoverAds) {
      _cancelAdSdkListener = AdHelper.runWhenSdkReady(adSdkReady, () {
        _cancelAdSdkListener = null;
        if (mounted && _canServeDiscoverAds) _preloadAdForIndex(2);
      });
    }
  }

  void _preloadAdForIndex(int index) {
    if (!_canServeDiscoverAds ||
        !adSdkReady.value ||
        _preloadedAds.containsKey(index) ||
        _loadingAdIndices.contains(index)) {
      return;
    }
    final unitId = AdHelper.munakasaFeedBannerId;
    if (unitId.isEmpty) return;
    _loadingAdIndices.add(index);

    late final BannerAd bannerAd;
    bannerAd = BannerAd(
      adUnitId: unitId,
      request: const AdRequest(),
      size: AdSize.mediumRectangle,
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          _loadingAdIndices.remove(index);
          if (!mounted || !_canServeDiscoverAds) {
            ad.dispose();
            return;
          }
          setState(() {
            _preloadedAds[index] = bannerAd;
          });
        },
        onAdFailedToLoad: (ad, err) {
          _loadingAdIndices.remove(index);
          ad.dispose();
          _preloadedAds.remove(index);
          AdHelper.recordAdFailure(
            placement: 'DiscoverPreloadBannerAd',
            adUnitId: unitId,
            code: err.code,
            message: err.message,
            domain: err.domain,
          );
        },
      ),
    );
    bannerAd.load();
  }

  void _cleanupAds(int currentIndex) {
    const int safeRange = 6;
    _preloadedAds.removeWhere((key, ad) {
      if ((key - currentIndex).abs() > safeRange) {
        ad.dispose();
        return true;
      }
      return false;
    });
  }

  @override
  void dispose() {
    _premiumSubscription?.close();
    _premiumSubscription = null;
    _disposeAllPreloadedAds();
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _fetchTeasers({bool isInitial = true}) async {
    if (!isInitial && !_hasMore) return;

    final int fetchLimit = isInitial ? 35 : 15;
    Query q = FirebaseFirestore.instance
        .collection('story_teasers')
        .orderBy('createdAt', descending: true)
        .limit(fetchLimit);

    if (_lastDoc != null && !isInitial) {
      q = q.startAfterDocument(_lastDoc!);
    }

    try {
      final snapshot = await q.get();
      if (snapshot.docs.isNotEmpty) {
        _lastDoc = snapshot.docs.last;
      }
      if (snapshot.docs.length < fetchLimit) {
        _hasMore = false;
      }

      final parsed =
          snapshot.docs.map((doc) => StoryTeaser.fromFirestore(doc)).toList();

      // Re-rank teasers using the reader's learned habit profile,
      // velocity, recency decay, and seen-item suppression.
      try {
        final habit = await ReadingHabitService.instance.getProfile();
        parsed.sort((a, b) {
          final scoreA = RecommendationEngine.calculateTeaserScore(
            id: a.id,
            authorId: a.authorId,
            text: a.teaserText,
            title: a.storyTitle,
            description: a.description,
            hasAudio: (a.backgroundAudioUrl ?? '').trim().isNotEmpty,
            likesCount: a.likesCount,
            viewsCount: a.viewsCount,
            createdAt: a.createdAt,
            habit: habit,
          );
          final scoreB = RecommendationEngine.calculateTeaserScore(
            id: b.id,
            authorId: b.authorId,
            text: b.teaserText,
            title: b.storyTitle,
            description: b.description,
            hasAudio: (b.backgroundAudioUrl ?? '').trim().isNotEmpty,
            likesCount: b.likesCount,
            viewsCount: b.viewsCount,
            createdAt: b.createdAt,
            habit: habit,
          );
          return scoreB.compareTo(scoreA);
        });
      } catch (e) {
        debugPrint('Teaser smart ranking fallback: $e');
      }

      if (isInitial) {
        _teasers = parsed;
        if (parsed.isEmpty) {
          _hasMore = false;
        } else {
          ReadingHabitService.instance.recordTeaserSeen(_teasers.first.id);
        }
      } else {
        final existingIds = _teasers.map((e) => e.id).toSet();
        _teasers.addAll(parsed.where((t) => !existingIds.contains(t.id)));
      }

      if (mounted) {
        setState(() {
          _hasError = false;
          _isLoading = false;
        });
      }
    } catch (e) {
      debugPrint("Error fetching teasers: $e");
      if (isInitial && mounted) {
        setState(() {
          _teasers = [];
          _hasError = true;
          _isLoading = false;
          _hasMore = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    const tDark = FolioTokens.dark;

    if (_isLoading) {
      return Scaffold(
        backgroundColor: tDark.bgCanvas,
        body: const DiscoverFeedSkeleton(),
      );
    }

    if (_teasers.isEmpty) {
      return Scaffold(
        backgroundColor: tDark.bgCanvas,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          iconTheme: const IconThemeData(color: Colors.white),
          title: Text(
            l10n.discover,
            style: FolioTypography.display(
              color: tDark.inkPrimary,
              fontSize: 20,
            ),
          ),
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: FolioBentoCard(
              backgroundColor: tDark.surfaceCard,
              borderColor: tDark.borderSubtle,
              padding: const EdgeInsets.all(26),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    _hasError
                        ? Icons.wifi_off_rounded
                        : Icons.auto_stories_outlined,
                    color: tDark.signalCoral,
                    size: 44,
                  ),
                  const SizedBox(height: 14),
                  Text(
                    _hasError
                        ? l10n.errorLoadingContent
                        : l10n.noDiscoverContent,
                    textAlign: TextAlign.center,
                    style: FolioTypography.body(
                      color: tDark.inkSecondary,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 18),
                  FolioTactileButton(
                    label: l10n.yenile,
                    leadingIcon: Icons.refresh_rounded,
                    onPressed: () {
                      setState(() {
                        _isLoading = true;
                        _hasError = false;
                        _hasMore = true;
                        _lastDoc = null;
                      });
                      _fetchTeasers(isInitial: true);
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: tDark.bgCanvas,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(6),
          child: FolioIconButton(
            icon: Icons.arrow_back_rounded,
            size: 38,
            borderRadius: 10,
            backgroundColor: tDark.surfaceCard.withValues(alpha: 0.85),
            iconColor: tDark.inkPrimary,
            borderColor: tDark.borderSubtle,
            onPressed: () => Navigator.pop(context),
          ),
        ),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                tDark.bgCanvas.withValues(alpha: 0.82),
                Colors.transparent,
              ],
            ),
          ),
        ),
        title: Row(
          children: [
            Text(
              l10n.discover,
              style: FolioTypography.display(
                color: tDark.inkPrimary,
                fontSize: 21,
                letterSpacing: -0.4,
              ),
            ),
            const SizedBox(width: 8),
            FolioMonoBadge(
              label: "CODY'S",
              backgroundColor: tDark.signalCoral,
              textColor: Colors.white,
              borderColor: Colors.transparent,
              fontSize: 9,
            ),
          ],
        ),
        actions: [
          if (FirebaseAuth.instance.currentUser != null)
            Padding(
              padding: const EdgeInsets.only(right: 10),
              child: FolioIconButton(
                icon: Icons.add_rounded,
                size: 38,
                borderRadius: 10,
                backgroundColor: tDark.signalCoral,
                iconColor: Colors.white,
                borderColor: tDark.signalCoral,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CreateTeaserScreen(
                        storyId: 'pending',
                        storyData: {},
                      ),
                    ),
                  );
                },
              ),
            ),
        ],
      ),
      body: Builder(
        builder: (context) {
          final premiumState = ref.watch(premiumProvider);
          final bool hideAds =
              kIsWeb || !AppConfig.adsEnabled || premiumState.isLoading || premiumState.isAdFree;

          final int organicCount = _teasers.length;
          // Balanced retention-friendly ad cadence: 1 ad every 7 organic teasers (was 1 every 2!)
          final int adCount = hideAds ? 0 : organicCount ~/ 7;
          final int totalItemCount = organicCount + adCount;

          return PageView.builder(
            controller: _pageController,
            scrollDirection: Axis.vertical,
            itemCount: totalItemCount,
            onPageChanged: (index) {
              if (index >= totalItemCount - 3) {
                _fetchTeasers(isInitial: false);
              }
              if (hideAds || (index + 1) % 8 != 0) {
                final organicIndex = hideAds ? index : index - (index ~/ 8);
                if (organicIndex >= 0 && organicIndex < _teasers.length) {
                  ReadingHabitService.instance
                      .recordTeaserSeen(_teasers[organicIndex].id);
                }
              }
              if (!hideAds) {
                _cleanupAds(index);
                final nextAdIndex = index + (8 - (index % 8)) - 1;
                if (nextAdIndex == index) {
                  _preloadAdForIndex(index + 8);
                } else if (nextAdIndex - index <= 2) {
                  _preloadAdForIndex(nextAdIndex);
                }
              }
            },
            itemBuilder: (context, index) {
              if (!hideAds && (index + 1) % 8 == 0) {
                return _buildAdPage(index, l10n);
              } else {
                final organicIndex = hideAds ? index : index - (index ~/ 8);
                return DiscoverFeedItem(
                  teaser: _teasers[organicIndex],
                  isFirstItem: organicIndex == 0,
                );
              }
            },
          );
        },
      ),
    );
  }

  Widget _buildAdPage(int index, AppLocalizations l10n) {
    const tDark = FolioTokens.dark;
    return Container(
      color: tDark.bgCanvas,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: tDark.surfaceCard,
                borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
                border: Border.all(
                  color: tDark.borderSubtle,
                  width: FolioMetrics.hairline,
                ),
              ),
              child: BannerAdWidget(
                adUnitId: AdHelper.munakasaFeedBannerId,
                size: AdSize.mediumRectangle,
                preloadedAd: _preloadedAds[index],
                margin: EdgeInsets.zero,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              l10n.swipeUpForNextCody,
              style: FolioTypography.mono(
                color: tDark.inkSecondary,
                fontSize: 11.5,
              ),
            ),
            const SizedBox(height: 8),
            Icon(Icons.keyboard_arrow_up_rounded, color: tDark.signalCoral),
          ],
        ),
      ),
    );
  }
}
