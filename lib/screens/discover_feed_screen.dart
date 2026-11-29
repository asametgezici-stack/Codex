import 'dart:ui';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/story_teaser.dart';
import 'discover_feed_item.dart';
import 'create_teaser_screen.dart';
import 'web/codys/web_codys_screen.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../widgets/Banner_Ad_Widget.dart';
import '../services/ad_helper.dart';
import '../providers/premium_provider.dart';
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
  bool _hasMore = true;
  DocumentSnapshot? _lastDoc;
  final Map<int, BannerAd> _preloadedAds = {};
  final Set<int> _loadingAdIndices = {};
  VoidCallback? _cancelAdSdkListener;

  @override
  void initState() {
    super.initState();
    _fetchTeasers();
    _cancelAdSdkListener = AdHelper.runWhenSdkReady(adSdkReady, () {
      _cancelAdSdkListener = null;
      if (mounted) _preloadAdForIndex(2);
    });
  }

  void _preloadAdForIndex(int index) {
    if (kIsWeb ||
        !adSdkReady.value ||
        _preloadedAds.containsKey(index) ||
        _loadingAdIndices.contains(index)) {
      return;
    }
    _loadingAdIndices.add(index);

    late final BannerAd bannerAd;
    bannerAd = BannerAd(
      adUnitId: AdHelper.munakasaFeedBannerId,
      request: const AdRequest(),
      size: AdSize.mediumRectangle,
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          _loadingAdIndices.remove(index);
          if (!mounted) {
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
          debugPrint('Preloaded BannerAd failed to load: $err');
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
    _cancelAdSdkListener?.call();
    _cancelAdSdkListener = null;
    for (var ad in _preloadedAds.values) {
      ad.dispose();
    }
    _preloadedAds.clear();
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _fetchTeasers({bool isInitial = true}) async {
    if (!isInitial && !_hasMore) return;

    Query q = FirebaseFirestore.instance
        .collection('story_teasers')
        .orderBy('createdAt', descending: true)
        .limit(10);

    if (_lastDoc != null && !isInitial) {
      q = q.startAfterDocument(_lastDoc!);
    }

    try {
      final snapshot = await q.get();
      if (snapshot.docs.isNotEmpty) {
        _lastDoc = snapshot.docs.last;
      }
      if (snapshot.docs.length < 10) {
        _hasMore = false;
      }

      final newTeasers =
          snapshot.docs.map((doc) => StoryTeaser.fromFirestore(doc)).toList();

      // If no teasers exist (because it's a new feature), add some dummy ones
      if (isInitial && newTeasers.isEmpty) {
        _teasers = _getDummyTeasers();
        _hasMore = false;
      } else {
        if (isInitial) {
          _teasers = newTeasers;
        } else {
          _teasers.addAll(newTeasers);
        }
      }

      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    } catch (e) {
      debugPrint("Error fetching teasers: $e");
      if (isInitial && mounted) {
        setState(() {
          _teasers = _getDummyTeasers();
          _isLoading = false;
          _hasMore = false;
        });
      }
    }
  }

  List<StoryTeaser> _getDummyTeasers() {
    return [
      StoryTeaser(
        id: '1',
        storyId: 'dummy1',
        authorId: 'auth1',
        authorName: 'Elara Yılmaz',
        storyTitle: 'Gölge Şehir',
        teaserText:
            '"O gece sokak lambaları hiç sönmedi. Ama karanlık her zamankinden daha keskindi. Beni bekleyen şeyin ne olduğunu bilmiyordum..."',
        gradientColors: ['#1A2980', '#26D0CE'],
        likesCount: 1420,
        viewsCount: 5000,
        createdAt: DateTime.now(),
      ),
      StoryTeaser(
        id: '2',
        storyId: 'dummy2',
        authorId: 'auth2',
        authorName: 'Aytuğ Can',
        storyTitle: 'Son Yıldız Gemisi',
        teaserText:
            'Kalkışa son on saniye. Dünya aşağıda küçük bir mavi nokta olana kadar arkama bakmadım. Biz hayatta kalan son insanlardık.',
        gradientColors: ['#FF416C', '#FF4B2B'],
        likesCount: 890,
        viewsCount: 2100,
        createdAt: DateTime.now(),
      ),
      StoryTeaser(
        id: '3',
        storyId: 'dummy3',
        authorId: 'auth3',
        authorName: 'Mavi Gece',
        storyTitle: 'Aşkın Binbir Tonu',
        teaserText:
            'Gözlerimi ondan alamıyordum. Yağmur altında sadece ikimiz vardık ve sanki zaman durmuştu.',
        gradientColors: ['#a18cd1', '#fbc2eb'],
        likesCount: 3200,
        viewsCount: 12000,
        createdAt: DateTime.now(),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    if (kIsWeb) {
      return const WebCodysScreen();
    }

    final l10n = AppLocalizations.of(context)!;
    if (_isLoading) {
      return const Scaffold(
        backgroundColor: Colors.black,
        body: Center(child: CircularProgressIndicator(color: Colors.white)),
      );
    }

    if (_teasers.isEmpty) {
        final l10n = AppLocalizations.of(context)!;
      return Scaffold(
        backgroundColor: Colors.black,
        body: Center(
          child: Text(
            l10n.noDiscoverContent,
            style: GoogleFonts.outfit(color: Colors.white),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.black,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        flexibleSpace: ClipRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
            child: Container(
              color: Colors.black.withValues(alpha: 0.2),
            ),
          ),
        ),
        title: Text(
          l10n.discover,
          style: GoogleFonts.outfit(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontSize: 24,
            shadows: [
              Shadow(
                color: Colors.black.withValues(alpha: 0.5),
                blurRadius: 10,
              )
            ],
          ),
        ),
        actions: [
          if (FirebaseAuth.instance.currentUser != null)
            IconButton(
              icon: const Icon(Icons.add_box_outlined,
                  color: Colors.white, size: 28),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CreateTeaserScreen(
                      storyId: "pending",
                      storyData: {},
                    ),
                  ),
                );
              },
            ),
        ],
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Builder(builder: (context) {
        final premiumState = ref.watch(premiumProvider);
        final bool isPremium = premiumState.isActive;

        final int organicCount = _teasers.length;
        final int adCount = isPremium ? 0 : organicCount ~/ 2;
        final int totalItemCount = organicCount + adCount;

        return PageView.builder(
          controller: _pageController,
          scrollDirection: Axis.vertical,
          allowImplicitScrolling: true,
          itemCount: totalItemCount,
          onPageChanged: (index) {
            if (index >= totalItemCount - 3) {
              _fetchTeasers(isInitial: false);
            }
            if (!isPremium) {
              _cleanupAds(index);
              final nextAdIndex = index +
                  (3 - (index % 3)) -
                  1; // Calculate exactly the next approaching ad index
              if (nextAdIndex == index) {
                // We're on an ad, maybe preload the next one?
                _preloadAdForIndex(index + 3);
              } else if (nextAdIndex - index <= 2) {
                _preloadAdForIndex(nextAdIndex);
              }
            }
          },
          itemBuilder: (context, index) {
            if (!isPremium && (index + 1) % 3 == 0) {
              return _buildAdPage(index);
            } else {
              final organicIndex = isPremium ? index : index - (index ~/ 3);
              return DiscoverFeedItem(
                teaser: _teasers[organicIndex],
                isFirstItem: organicIndex == 0,
              );
            }
          },
        );
      }),
    );
  }

  Widget _buildAdPage(int index) {
    return Container(
      color: Colors.black,
      child: Stack(
        children: [
          // Background Gradient to match the aesthetic
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF1c1c1c), Colors.black],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          // The Ad Widget placed centrally
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  AppLocalizations.of(context)!.sponsoredAd,
                  style: GoogleFonts.outfit(
                    color: Colors.white54,
                    fontSize: 12,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  constraints:
                      const BoxConstraints(minHeight: 300, minWidth: 300),
                  child: BannerAdWidget(
                    adUnitId: AdHelper.munakasaFeedBannerId,
                    size: AdSize.mediumRectangle,
                    preloadedAd: _preloadedAds[index],
                  ),
                ),
                const SizedBox(height: 32),
                Text(
                  AppLocalizations.of(context)!.swipeUpForNextCody,
                  style: GoogleFonts.outfit(
                    color: Colors.white54,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 8),
                const Icon(Icons.keyboard_arrow_up, color: Colors.white54),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
