import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'coin_store_screen.dart';
import '../services/ad_helper.dart';
import '../services/app_config_service.dart';
import '../services/notification_service.dart';
import '../main.dart' show adSdkReady;
import '../theme/mobile_folio_theme.dart';
import '../widgets/common/codex_cached_image.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/skeleton/skeleton_loaders.dart';
import '../widgets/story/tip_dialog.dart';
import '../providers/premium_provider.dart';
import '../providers/story_provider.dart';

class InteractiveStoryReaderScreen extends ConsumerStatefulWidget {
  final Map<String, dynamic> storyData;
  final String storyId;

  const InteractiveStoryReaderScreen({
    super.key,
    required this.storyData,
    required this.storyId,
  });

  @override
  ConsumerState<InteractiveStoryReaderScreen> createState() =>
      _InteractiveStoryReaderScreenState();
}

class _InteractiveStoryReaderScreenState
    extends ConsumerState<InteractiveStoryReaderScreen> {
  AppLocalizations get l10n => AppLocalizations.of(context)!;
  DocumentSnapshot? _currentNode;
  final Map<String, DocumentSnapshot> _nodeCache = {};
  final List<String> _nodeHistory = [];
  final Set<String> _discoveredEndings = {};
  int _totalEndingsCount = 0;
  bool _isLoading = true;
  String? _errorMsg;
  int _nodeTransitionCount = 0;

  // Reklam
  InterstitialAd? _interstitialAd;
  VoidCallback? _cancelAdSdkListener;
  ProviderSubscription<PremiumState>? _premiumSubscription;

  // Sosyal
  final String _currentUserId = FirebaseAuth.instance.currentUser?.uid ?? '';
  bool _isLiked = false;
  int _likeCount = 0;
  int _commentCount = 0;

  @override
  void initState() {
    super.initState();
    _loadRootNode();
    _premiumSubscription = ref.listenManual<PremiumState>(
      premiumProvider,
      (previous, next) {
        if (!mounted) return;
        if (next.isAdFree) {
          _cancelAdSdkListener?.call();
          _cancelAdSdkListener = null;
          _interstitialAd?.dispose();
          _interstitialAd = null;
        } else if (!next.isLoading && _interstitialAd == null) {
          _loadInterstitialAd();
        }
      },
    );
    _loadInterstitialAd();
    _loadSocialData();
  }

  @override
  void dispose() {
    _premiumSubscription?.close();
    _premiumSubscription = null;
    _cancelAdSdkListener?.call();
    _cancelAdSdkListener = null;
    _interstitialAd?.dispose();
    super.dispose();
  }

  bool get _canServeAds {
    if (kIsWeb || !AppConfig.adsEnabled) return false;
    final premiumState = ref.read(premiumProvider);
    return !premiumState.isLoading && !premiumState.isAdFree;
  }

  // ==================== REKLAM ====================
  void _loadInterstitialAd() {
    if (!_canServeAds) return;
    _cancelAdSdkListener?.call();
    _cancelAdSdkListener = AdHelper.runWhenSdkReady(adSdkReady, () {
      _cancelAdSdkListener = null;
      if (!mounted || !_canServeAds) return;
      final unitId = AdHelper.readingScreenInterstitialId;
      if (unitId.isEmpty) return;
      InterstitialAd.load(
        adUnitId: unitId,
        request: const AdRequest(),
        adLoadCallback: InterstitialAdLoadCallback(
          onAdLoaded: (ad) {
            if (!mounted || !_canServeAds) {
              ad.dispose();
              return;
            }
            _interstitialAd?.dispose();
            _interstitialAd = ad;
          },
          onAdFailedToLoad: (err) => AdHelper.recordAdFailure(
            placement: 'InteractiveInterstitialAd',
            adUnitId: unitId,
            code: err.code,
            message: err.message,
            domain: err.domain,
          ),
        ),
      );
    });
  }

  void _showAdThenNavigate(String targetNodeId) {
    final currentId = _currentNode?.id;
    if (currentId != null && currentId.isNotEmpty) {
      _nodeHistory.add(currentId);
    }
    _nodeTransitionCount++;

    final canShowAd = _canServeAds;

    // Her 3 geçişte bir reklam göster (Premium değilse ve reklamlar açıksa)
    if (canShowAd && _nodeTransitionCount % 3 == 0 && _interstitialAd != null) {
      final adToShow = _interstitialAd!;
      _interstitialAd = null;
      adToShow.fullScreenContentCallback = FullScreenContentCallback(
        onAdDismissedFullScreenContent: (ad) {
          ad.dispose();
          _loadNodeById(targetNodeId);
        },
        onAdFailedToShowFullScreenContent: (ad, error) {
          ad.dispose();
          _loadNodeById(targetNodeId);
        },
      );
      adToShow.show();
      _loadInterstitialAd(); // Sonraki için yenisi yükle
    } else {
      _loadNodeById(targetNodeId);
    }
  }

  void _goBackNode() {
    if (_nodeHistory.isEmpty) return;
    final previousId = _nodeHistory.removeLast();
    _loadNodeById(previousId);
  }

  // ==================== SOSYAL VERİ ====================
  Future<void> _loadSocialData() async {
    if (_currentUserId.isEmpty) return;

    try {
      // Beğeni durumu
      final likeDoc = await FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .collection('likes')
          .doc(_currentUserId)
          .get();

      // Hikaye istatistikleri
      final storyDoc = await FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .get();

      final stats = (storyDoc.data()?['stats'] as Map<String, dynamic>?) ?? {};

      if (mounted) {
        setState(() {
          _isLiked = likeDoc.exists;
          _likeCount = stats['likes'] ?? 0;
          _commentCount = stats['comments'] ?? 0;
        });
      }
    } catch (_) {}
  }

  Future<void> _toggleLike() async {
      final l10n = AppLocalizations.of(context)!;
    if (_currentUserId.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.likeLoginRequired)),
      );
      return;
    }

    final likeRef = FirebaseFirestore.instance
        .collection('stories')
        .doc(widget.storyId)
        .collection('likes')
        .doc(_currentUserId);
    final storyRef =
        FirebaseFirestore.instance.collection('stories').doc(widget.storyId);

    setState(() => _isLiked = !_isLiked);

    try {
      if (_isLiked) {
        await likeRef.set({'timestamp': FieldValue.serverTimestamp()});
        await storyRef.set({
          'stats': {'likes': FieldValue.increment(1)}
        }, SetOptions(merge: true));
        setState(() => _likeCount++);
      } else {
        await likeRef.delete();
        await storyRef.set({
          'stats': {'likes': FieldValue.increment(-1)}
        }, SetOptions(merge: true));
        setState(() => _likeCount = (_likeCount - 1).clamp(0, 999999));
      }
    } catch (_) {
      setState(() => _isLiked = !_isLiked); // Geri al
    }
  }

  void _showCommentsSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => _InteractiveCommentsSheet(
        storyId: widget.storyId,
        currentUserId: _currentUserId,
        onCommentAdded: () => setState(() => _commentCount++),
      ),
    );
  }

  void _showTipDialog() {
    if (_currentUserId.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.giftLoginRequired)),
      );
      return;
    }

    final authorId = (widget.storyData['authorId'] ?? '').toString();

    if (authorId == _currentUserId) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.kendiHikayenizeHediyeGonderemezsiniz)),
      );
      return;
    }

    if (authorId.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.buHikayeIcinHediye)),
      );
      return;
    }

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) => TipDialog(
        onTipSelected: (amount) => _sendTip(amount, authorId),
      ),
    );
  }

  Future<void> _sendTip(int amount, String authorId) async {
    final storyTitle = (widget.storyData['title'] ?? '').toString();
    final authorName = (widget.storyData['authorName'] ?? '').toString();
    try {
      await ref.read(storyDetailsProvider(widget.storyId).notifier).sendTip(
            authorId: authorId,
            amount: amount,
            storyTitle: storyTitle,
          );

      if (!mounted) return;
      FirebaseFirestore.instance.collection('users').doc(_currentUserId).set({
        'stats': {'gifts_sent': FieldValue.increment(1)},
      }, SetOptions(merge: true));

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.giftSentSuccess(amount)),
          backgroundColor: Colors.green,
        ),
      );

      final currentUser = FirebaseAuth.instance.currentUser;
      if (currentUser != null) {
        final senderName = currentUser.displayName ?? l10n.anonymousLabel;
        await NotificationService.sendInAppNotification(
          targetUserId: authorId,
          title: l10n.giftReceivedTitle,
          body: l10n.giftReceivedBody(senderName, storyTitle, amount),
          type: 'gift',
          senderName: senderName,
          senderImg: currentUser.photoURL,
          relatedId: widget.storyId,
          storyTitle: storyTitle,
        );
        await NotificationService.sendInAppNotification(
          targetUserId: currentUser.uid,
          title: l10n.giftSentTitle,
          body: l10n.giftSentBody(authorName, amount),
          type: 'system',
          relatedId: widget.storyId,
          allowSelfNotification: true,
        );
      }
    } catch (e) {
      if (!mounted) return;
      if (e.toString().contains('INSUFFICIENT_BALANCE') || e.toString().contains('YETERSİZ')) {
        _showLowBalanceDialog();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.giftSentError(e.toString())),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _showLowBalanceDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.insufficientCoins),
        content: Text(l10n.insufficientCoinsBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CoinStoreScreen()),
              );
            },
            child: Text(l10n.goToStore),
          ),
        ],
      ),
    );
  }

  Future<void> _recordDiscoveredEnding(DocumentSnapshot doc) async {
    final data = doc.data() as Map<String, dynamic>? ?? {};
    if (data['isEndNode'] != true) return;
    if (_discoveredEndings.add(doc.id)) {
      try {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setStringList(
          'codex_inter_endings_${widget.storyId}',
          _discoveredEndings.toList(),
        );
      } catch (_) {}
    }
  }

  // ==================== DÜĞÜM YÜKLEME (1-READ CACHE BILLING SHIELD) ====================
  Future<void> _loadRootNode() async {
    setState(() {
      _isLoading = true;
      _errorMsg = null;
    });

    try {
      // Load saved discovered endings locally (0 Firestore cost)
      try {
        final prefs = await SharedPreferences.getInstance();
        final saved = prefs.getStringList('codex_inter_endings_${widget.storyId}');
        if (saved != null) {
          _discoveredEndings
            ..clear()
            ..addAll(saved);
        }
      } catch (_) {}

      // Fetch ALL nodes ONCE if cache is empty; reuse memory cache on Restart!
      if (_nodeCache.isEmpty) {
        final qs = await FirebaseFirestore.instance
            .collection('stories')
            .doc(widget.storyId)
            .collection('chapters')
            .orderBy('createdAt', descending: false)
            .get();

        if (qs.docs.isEmpty) {
          setState(() {
            _errorMsg = AppLocalizations.of(context)!.noContentYet;
            _isLoading = false;
          });
          return;
        }

        int endings = 0;
        for (final d in qs.docs) {
          _nodeCache[d.id] = d;
          if ((d.data())['isEndNode'] == true) endings++;
        }
        _totalEndingsCount = endings;
      }

      DocumentSnapshot? rootNode;
      for (final doc in _nodeCache.values) {
        final data = doc.data() as Map<String, dynamic>? ?? {};
        if (data['isRoot'] == true) {
          rootNode = doc;
          break;
        }
      }
      rootNode ??= _nodeCache.values.first;

      await _recordDiscoveredEnding(rootNode);
      if (!mounted) return;
      setState(() {
        _currentNode = rootNode;
        _nodeHistory.clear();
        _isLoading = false;
        _nodeTransitionCount = 0;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMsg = AppLocalizations.of(context)!.errorOccurred(e.toString());
        _isLoading = false;
      });
    }
  }

  Future<void> _loadNodeById(String nodeId) async {
    final cached = _nodeCache[nodeId];
    if (cached != null) {
      await _recordDiscoveredEnding(cached);
      if (!mounted) return;
      setState(() {
        _currentNode = cached;
        _isLoading = false;
      });
      return;
    }

    setState(() => _isLoading = true);

    try {
      final doc = await FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .collection('chapters')
          .doc(nodeId)
          .get();

      if (doc.exists) {
        _nodeCache[doc.id] = doc;
        await _recordDiscoveredEnding(doc);
        if (!mounted) return;
        setState(() {
          _currentNode = doc;
          _isLoading = false;
        });
      } else {
        if (!mounted) return;
        setState(() {
          _errorMsg = AppLocalizations.of(context)!.targetNodeNotFound;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMsg = AppLocalizations.of(context)!.errorOccurred(e.toString());
        _isLoading = false;
      });
    }
  }

  // ==================== UI ====================
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final t = context.folio;

    return Scaffold(
      backgroundColor: t.bgCanvas,
      extendBody: true,
      body: Stack(
        children: [
          Positioned.fill(
            child: Container(color: t.bgCanvas),
          ),

          // 2. Content
          _buildBody(isDark),

          Positioned(
            top: MediaQuery.of(context).padding.top + 10,
            left: 16,
            right: 16,
            child: Row(
              children: [
                FolioIconButton(
                  icon: Icons.arrow_back_rounded,
                  onPressed: () => Navigator.pop(context),
                  size: 40,
                  backgroundColor: t.surfaceCard,
                  iconColor: t.inkPrimary,
                ),
                if (_nodeHistory.isNotEmpty) ...[
                  const SizedBox(width: 6),
                  FolioIconButton(
                    icon: Icons.undo_rounded,
                    tooltip: l10n.goBack,
                    onPressed: _goBackNode,
                    size: 40,
                    backgroundColor: t.surfaceCard,
                    iconColor: t.signalCoral,
                  ),
                ],
                const SizedBox(width: 8),
                Expanded(
                  child: Container(
                    height: 40,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: t.surfaceCard,
                      borderRadius:
                          BorderRadius.circular(FolioMetrics.midRadius),
                      border: Border.all(
                          color: t.borderSubtle, width: FolioMetrics.hairline),
                    ),
                    child: Row(
                      children: [
                        FolioMonoBadge(
                          label: l10n.interactiveV2StepCounter(_nodeTransitionCount + 1),
                          backgroundColor:
                              t.signalCoral.withValues(alpha: 0.14),
                          textColor: t.signalCoral,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            widget.storyData['title'] ?? l10n.formatInteractive,
                            style: FolioTypography.body(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w700,
                              color: t.inkPrimary,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (_totalEndingsCount > 0) ...[
                          const SizedBox(width: 6),
                          FolioMonoBadge(
                            label: '🏆 ${_discoveredEndings.length}/$_totalEndingsCount',
                            backgroundColor: t.petrolTeal.withValues(alpha: 0.14),
                            textColor: t.petrolTeal,
                            fontSize: 10,
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                FolioIconButton(
                  icon: Icons.refresh_rounded,
                  onPressed: _loadRootNode,
                  size: 40,
                  backgroundColor: t.surfaceCard,
                  iconColor: t.inkPrimary,
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildSocialBar(isDark),
    );
  }

  // ==================== SOSYAL BAR (Alt Kısım) ====================
  Widget _buildSocialBar(bool isDark) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    return Container(
      height: 68,
      margin: EdgeInsets.only(
        left: 16,
        right: 16,
        bottom: MediaQuery.of(context).padding.bottom + 10,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: t.contrastBlock,
        borderRadius: BorderRadius.circular(FolioMetrics.capsuleRadius),
        border: Border.all(
          color: t.contrastBlock,
          width: FolioMetrics.hairline,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.22),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _socialButton(
            icon:
                _isLiked ? Icons.favorite_rounded : Icons.favorite_border_rounded,
            label: _likeCount > 0 ? '$_likeCount' : l10n.begen,
            color: _isLiked ? t.signalCoral : t.contrastInk,
            onTap: _toggleLike,
          ),
          _socialButton(
            icon: Icons.chat_bubble_outline_rounded,
            label: _commentCount > 0 ? '$_commentCount' : l10n.yorum,
            color: t.contrastInk,
            onTap: _showCommentsSheet,
          ),
          _socialButton(
            icon: Icons.card_giftcard_rounded,
            label: l10n.hediye,
            color: t.signalCoral,
            onTap: _showTipDialog,
          ),
          _socialButton(
            icon: Icons.share_rounded,
            label: l10n.paylas,
            color: t.contrastInk,
            onTap: () {
              final storyTitle =
                  widget.storyData['title'] ?? l10n.isimsizHikaye;
              SharePlus.instance.share(
                ShareParams(
                  text: l10n.interaktifHikayePaylasMetni(storyTitle),
                  subject: storyTitle,
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _socialButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: () {
        HapticFeedback.lightImpact();
        onTap();
      },
      borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 22, color: color),
            const SizedBox(height: 3),
            Text(
              label,
              style: FolioTypography.mono(
                fontSize: 10,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==================== BODY ====================
  Widget _buildBody(bool isDark) {
    final t = context.folio;
    if (_isLoading) {
      return const SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(20, 80, 20, 20),
          child: CommentListSkeleton(count: 5),
        ),
      );
    }

    if (_errorMsg != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error_outline, size: 54, color: t.statusDanger),
              const SizedBox(height: 16),
              Text(
                _errorMsg!,
                textAlign: TextAlign.center,
                style: FolioTypography.body(fontSize: 15, color: t.inkSecondary),
              ),
              const SizedBox(height: 24),
              FolioTactileButton(
                label: AppLocalizations.of(context)!.goBack,
                variant: FolioButtonVariant.outlineHairline,
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
        ),
      );
    }

    if (_currentNode == null) {
      return Center(
        child: Text(
          AppLocalizations.of(context)!.noDataFound,
          style: FolioTypography.body(fontSize: 15, color: t.inkPrimary),
        ),
      );
    }

    final data = _currentNode!.data() as Map<String, dynamic>;
    final content = data['content'] ?? '';
    final bool isEndNode = data['isEndNode'] == true;
    final List options = data['options'] ?? [];
    final String nodeTitle = data['title'] ?? '';

    return SafeArea(
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 380),
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeInCubic,
        transitionBuilder: (child, animation) => FadeTransition(
          opacity: animation,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.04),
              end: Offset.zero,
            ).animate(animation),
            child: child,
          ),
        ),
        child: ListView(
          key: ValueKey<String>(_currentNode!.id),
          padding: const EdgeInsets.fromLTRB(16, 74, 16, 130),
          children: [
            FolioBentoCard(
              borderRadius: FolioMetrics.outerRadius,
              padding: const EdgeInsets.all(22),
              backgroundColor: t.surfaceCard,
              borderColor: t.borderSubtle,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (nodeTitle.isNotEmpty) ...[
                    Row(
                      children: [
                        Container(
                          width: 4,
                          height: 14,
                          color: t.signalCoral,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            nodeTitle.toUpperCase(),
                            style: FolioTypography.mono(
                              fontSize: 11,
                              letterSpacing: 1.4,
                              color: t.signalCoral,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                  ],
                  Text(
                    content.replaceAll('\\n', '\n'),
                    style: GoogleFonts.merriweather(
                      fontSize: 17.5,
                      height: 1.85,
                      color: t.inkPrimary,
                      letterSpacing: 0.15,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            if (isEndNode)
              _buildEndNodeUI(isDark)
            else ...[
              Row(
                children: [
                  Expanded(
                    child: Divider(
                      color: t.borderSubtle,
                      thickness: FolioMetrics.hairline,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Text(
                      folioUpper(context, l10n.kaderiniSec),
                      style: FolioTypography.mono(
                        letterSpacing: 1.6,
                        color: t.inkMuted,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Divider(
                      color: t.borderSubtle,
                      thickness: FolioMetrics.hairline,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              if (options.isEmpty)
                Center(
                  child: Text(
                    l10n.yolunSonuBelirsiz,
                    style: FolioTypography.body(color: t.inkMuted),
                  ),
                )
              else
                ...options.asMap().entries.map(
                    (entry) => _buildOptionButton(entry.value, isDark, entry.key)),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildOptionButton(Map opt, bool isDark, int index) {
    final t = context.folio;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: FolioBentoCard(
        borderRadius: FolioMetrics.midRadius,
        padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 18),
        backgroundColor: t.surfaceCard,
        borderColor: t.borderSubtle,
        onTap: () {
          HapticFeedback.mediumImpact();
          if (opt['targetNodeId'] != null) {
            _showAdThenNavigate(opt['targetNodeId']);
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                  content: Text(AppLocalizations.of(context)!.optionNotLinked)),
            );
          }
        },
        child: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: t.contrastBlock,
                borderRadius: BorderRadius.circular(FolioMetrics.innerRadius),
              ),
              child: Center(
                child: Text(
                  String.fromCharCode(65 + index),
                  style: FolioTypography.mono(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: t.contrastInk,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                opt['text'] ?? AppLocalizations.of(context)!.notSet,
                style: FolioTypography.body(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: t.inkPrimary,
                  height: 1.3,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Transform.rotate(
              angle: index == 0 ? -0.4 : (index == 2 ? 0.4 : 0),
              child: Icon(
                index == 0
                    ? Icons.north_east_rounded
                    : (index == 2
                        ? Icons.south_east_rounded
                        : Icons.east_rounded),
                size: 18,
                color: t.signalCoral,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEndNodeUI(bool isDark) {
    final t = context.folio;
    final l10n = AppLocalizations.of(context)!;
    final data = _currentNode?.data() as Map<String, dynamic>? ?? {};
    final tone = (data['endingType'] ?? 'neutral').toString();

    final ({String emoji, String label, Color color}) endingMeta = switch (tone) {
      'good' => (
          emoji: '✨',
          label: l10n.interactiveV2EndingGood,
          color: t.statusSuccess,
        ),
      'bad' => (
          emoji: '💀',
          label: l10n.interactiveV2EndingBad,
          color: t.statusDanger,
        ),
      'secret' => (
          emoji: '🔮',
          label: l10n.interactiveV2EndingSecret,
          color: const Color(0xFFD97706),
        ),
      _ => (
          emoji: '🏁',
          label: l10n.interactiveV2EndingNeutral,
          color: t.signalCoral,
        ),
    };

    return FolioBentoCard(
      borderRadius: FolioMetrics.outerRadius,
      padding: const EdgeInsets.all(26),
      backgroundColor: t.surfaceCard,
      borderColor: endingMeta.color,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: endingMeta.color.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
            ),
            child: Text(
              endingMeta.emoji,
              style: const TextStyle(fontSize: 34),
            ),
          ),
          const SizedBox(height: 16),
          FolioMonoBadge(
            label: endingMeta.label.toUpperCase(),
            backgroundColor: endingMeta.color.withValues(alpha: 0.14),
            textColor: endingMeta.color,
          ),
          const SizedBox(height: 10),
          Text(
            folioUpper(context, l10n.storyEnd),
            style: FolioTypography.display(
              fontSize: 22,
              letterSpacing: 1.5,
              color: t.inkPrimary,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            l10n.storyEndSteps(_nodeTransitionCount),
            textAlign: TextAlign.center,
            style: FolioTypography.body(color: t.inkSecondary),
          ),
          if (_totalEndingsCount > 0) ...[
            const SizedBox(height: 10),
            FolioMonoBadge(
              label:
                  '🏆 ${l10n.interactiveV2EndingsDiscovered(_discoveredEndings.length, _totalEndingsCount)}',
              backgroundColor: t.petrolTeal.withValues(alpha: 0.14),
              textColor: t.petrolTeal,
            ),
          ],
          const SizedBox(height: 22),
          FolioTactileButton(
            label: l10n.playAgainDiff,
            leadingIcon: Icons.refresh_rounded,
            variant: FolioButtonVariant.primaryCoral,
            expanded: true,
            trailingArrow: true,
            onPressed: _loadRootNode,
          ),
        ],
      ),
    );
  }
}

// ==================== YORUM ALT SAYFASI ====================
class _InteractiveCommentsSheet extends StatefulWidget {
  final String storyId;
  final String currentUserId;
  final VoidCallback onCommentAdded;

  const _InteractiveCommentsSheet({
    required this.storyId,
    required this.currentUserId,
    required this.onCommentAdded,
  });

  @override
  State<_InteractiveCommentsSheet> createState() =>
      _InteractiveCommentsSheetState();
}

class _InteractiveCommentsSheetState extends State<_InteractiveCommentsSheet> {
  final _commentController = TextEditingController();
  bool _isSending = false;

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  Future<void> _sendComment() async {
      final l10n = AppLocalizations.of(context)!;
    final text = _commentController.text.trim();
    if (text.isEmpty || widget.currentUserId.isEmpty) return;

    final fallbackAnon = AppLocalizations.of(context)!.anonymous;
    setState(() => _isSending = true);

    try {
      // Kullanıcı bilgilerini çek
      final userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(widget.currentUserId)
          .get();
      final userData = userDoc.data() ?? {};

      final resolvedPic =
          (userData['profilePic'] ?? userData['photoUrl'] ?? '').toString();
      await FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .collection('comments')
          .add({
        'userId': widget.currentUserId,
        'userName': userData['name'] ?? fallbackAnon,
        'userPic': resolvedPic,
        'userAvatar': resolvedPic,
        'text': text,
        'timestamp': FieldValue.serverTimestamp(),
        'createdAt': FieldValue.serverTimestamp(),
      });

      // İstatistik güncelle
      await FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .set({
        'stats': {'comments': FieldValue.increment(1)}
      }, SetOptions(merge: true));

      _commentController.clear();
      widget.onCommentAdded();

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.yorumunuzGonderildi),
              backgroundColor: Colors.green),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.error(e.toString())), backgroundColor: Colors.red),
        );
      }
    } finally {
      if (mounted) setState(() => _isSending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return DraggableScrollableSheet(
      initialChildSize: 0.7,
      minChildSize: 0.4,
      maxChildSize: 0.9,
      builder: (ctx, scrollController) {
        final t = ctx.folio;
        return Container(
          decoration: BoxDecoration(
            color: t.surfaceCard,
            borderRadius: const BorderRadius.vertical(
                top: Radius.circular(FolioMetrics.outerRadius)),
            border: Border.all(
                color: t.borderSubtle, width: FolioMetrics.hairline),
          ),
          child: Column(
            children: [
              Container(
                margin: const EdgeInsets.only(top: 12),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: t.borderSubtle,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  l10n.commentsTitle,
                  style: FolioTypography.display(
                    fontSize: 18,
                    color: t.inkPrimary,
                  ),
                ),
              ),
              Divider(
                  height: 1,
                  color: t.borderSubtle,
                  thickness: FolioMetrics.hairline),
              Expanded(
                child: StreamBuilder<QuerySnapshot>(
                  stream: FirebaseFirestore.instance
                      .collection('stories')
                      .doc(widget.storyId)
                      .collection('comments')
                      .orderBy('timestamp', descending: true)
                      .limit(50)
                      .snapshots(),
                  builder: (ctx, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Padding(
                        padding: EdgeInsets.only(top: 12),
                        child: CommentListSkeleton(count: 4),
                      );
                    }
                    final comments = snapshot.data?.docs ?? [];
                    if (comments.isEmpty) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.chat_bubble_outline,
                                size: 44, color: t.inkMuted),
                            const SizedBox(height: 12),
                            Text(
                              l10n.henuzYorumYoknilkYorumu,
                              textAlign: TextAlign.center,
                              style:
                                  FolioTypography.body(color: t.inkSecondary),
                            ),
                          ],
                        ),
                      );
                    }
                    return ListView.builder(
                      controller: scrollController,
                      itemCount: comments.length,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      itemBuilder: (ctx, i) {
                        final data = comments[i].data() as Map<String, dynamic>;
                        return _buildCommentTile(data, t);
                      },
                    );
                  },
                ),
              ),
              Container(
                padding: EdgeInsets.only(
                  left: 16,
                  right: 12,
                  top: 10,
                  bottom: MediaQuery.of(context).viewInsets.bottom + 10,
                ),
                decoration: BoxDecoration(
                  color: t.bgCanvas,
                  border: Border(
                    top: BorderSide(
                        color: t.borderSubtle, width: FolioMetrics.hairline),
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _commentController,
                        style: FolioTypography.body(color: t.inkPrimary),
                        decoration: InputDecoration(
                          hintText: l10n.yorumunuzuYazin,
                          hintStyle: FolioTypography.body(
                              fontSize: 13, color: t.inkMuted),
                          border: OutlineInputBorder(
                            borderRadius:
                                BorderRadius.circular(FolioMetrics.midRadius),
                            borderSide: BorderSide(
                                color: t.borderSubtle,
                                width: FolioMetrics.hairline),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius:
                                BorderRadius.circular(FolioMetrics.midRadius),
                            borderSide: BorderSide(
                                color: t.borderSubtle,
                                width: FolioMetrics.hairline),
                          ),
                          filled: true,
                          fillColor: t.surfaceCard,
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 10),
                        ),
                        maxLines: 3,
                        minLines: 1,
                      ),
                    ),
                    const SizedBox(width: 8),
                    FolioIconButton(
                      icon: Icons.send_rounded,
                      onPressed: _isSending ? null : _sendComment,
                      size: 40,
                      backgroundColor: t.signalCoral,
                      iconColor: Colors.white,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCommentTile(Map<String, dynamic> data, FolioTokens t) {
    final l10n = AppLocalizations.of(context);
    final timestamp = data['timestamp'] as Timestamp?;
    final timeStr = timestamp != null ? _formatTimeAgo(timestamp.toDate()) : '';

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CodexAvatar(
            imageUrl: (data['userAvatar'] ?? '').toString(),
            name: (data['userName'] ?? 'A').toString(),
            radius: 18,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      data['userName'] ?? (l10n?.anonim ?? 'Anonim'),
                      style: FolioTypography.body(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: t.inkPrimary,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      timeStr,
                      style: FolioTypography.mono(
                        fontSize: 10,
                        color: t.inkMuted,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  data['text'] ?? '',
                  style: FolioTypography.body(color: t.inkSecondary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatTimeAgo(DateTime dateTime) {
    final l10n = AppLocalizations.of(context);
    final diff = DateTime.now().difference(dateTime);
    if (diff.inMinutes < 1) return l10n?.azOnce ?? "Just now";
    if (diff.inMinutes < 60) return '${diff.inMinutes}m';
    if (diff.inHours < 24) return '${diff.inHours}h';
    if (diff.inDays < 7) return '${diff.inDays}d';
    return '${dateTime.day}/${dateTime.month}/${dateTime.year}';
  }
}
