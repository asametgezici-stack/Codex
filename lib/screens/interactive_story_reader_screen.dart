import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_animate/flutter_animate.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:share_plus/share_plus.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/ad_helper.dart';
import '../main.dart' show adSdkReady;
import '../widgets/story/tip_dialog.dart';
import '../providers/premium_provider.dart';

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
  bool _isLoading = true;
  String? _errorMsg;
  int _nodeTransitionCount = 0;

  // Reklam
  InterstitialAd? _interstitialAd;
  VoidCallback? _cancelAdSdkListener;

  // Sosyal
  final String _currentUserId = FirebaseAuth.instance.currentUser?.uid ?? '';
  bool _isLiked = false;
  int _likeCount = 0;
  int _commentCount = 0;

  @override
  void initState() {
    super.initState();
    _loadRootNode();
    _loadInterstitialAd();
    _loadSocialData();
  }

  @override
  void dispose() {
    _cancelAdSdkListener?.call();
    _cancelAdSdkListener = null;
    _interstitialAd?.dispose();
    super.dispose();
  }

  // ==================== REKLAM ====================
  void _loadInterstitialAd() {
    if (kIsWeb) return;
    _cancelAdSdkListener?.call();
    _cancelAdSdkListener = AdHelper.runWhenSdkReady(adSdkReady, () {
      _cancelAdSdkListener = null;
      if (!mounted) return;
      InterstitialAd.load(
        adUnitId: AdHelper.readingScreenInterstitialId,
        request: const AdRequest(),
        adLoadCallback: InterstitialAdLoadCallback(
          onAdLoaded: (ad) {
            if (!mounted) {
              ad.dispose();
              return;
            }
            _interstitialAd?.dispose();
            _interstitialAd = ad;
          },
          onAdFailedToLoad: (err) =>
              debugPrint('Interactive InterstitialAd failed to load: $err'),
        ),
      );
    });
  }

  void _showAdThenNavigate(String targetNodeId) {
    _nodeTransitionCount++;

    final isPremium = ref.read(premiumProvider).isPremium;

    // Her 3 geçişte bir reklam göster (Premium değilse)
    if (!isPremium && _nodeTransitionCount % 3 == 0 && _interstitialAd != null) {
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
      final l10n = AppLocalizations.of(context)!;
    if (_currentUserId.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text(AppLocalizations.of(context)!.giftLoginRequired)),
      );
      return;
    }

    final authorId = widget.storyData['authorId'] ?? '';
    
    if (authorId == _currentUserId) {
        final l10n = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.kendiHikayenizeHediyeGonderemezsiniz)),
      );
      return;
    }

    if (authorId.isEmpty) {
        final l10n = AppLocalizations.of(context)!;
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
        onTipSelected: (amount) async {
          try {
            await FirebaseFirestore.instance.collection('tips').add({
              'senderId': _currentUserId,
              'recipientId': authorId,
              'storyId': widget.storyId,
              'amount': amount,
              'timestamp': FieldValue.serverTimestamp(),
            });

            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                    content: Text(
                        AppLocalizations.of(context)!.giftSentSuccess(amount)),
                    backgroundColor: Colors.green),
              );
            }
          } catch (e) {
            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                    content: Text(AppLocalizations.of(context)!
                        .giftSentError(e.toString())),
                    backgroundColor: Colors.red),
              );
            }
          }
        },
      ),
    );
  }

  // ==================== DÜĞÜM YÜKLEME ====================
  Future<void> _loadRootNode() async {
    setState(() {
      _isLoading = true;
      _errorMsg = null;
    });

    try {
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

      DocumentSnapshot? rootNode;
      try {
        rootNode = qs.docs.firstWhere((doc) {
          final Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
          return data['isRoot'] == true;
        });
      } catch (_) {
        rootNode = qs.docs.first;
      }

      setState(() {
        _currentNode = rootNode;
        _isLoading = false;
        _nodeTransitionCount = 0;
      });
    } catch (e) {
      setState(() {
        _errorMsg = AppLocalizations.of(context)!.errorOccurred(e.toString());
        _isLoading = false;
      });
    }
  }

  Future<void> _loadNodeById(String nodeId) async {
    setState(() => _isLoading = true);

    try {
      final doc = await FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .collection('chapters')
          .doc(nodeId)
          .get();

      if (doc.exists) {
        setState(() {
          _currentNode = doc;
          _isLoading = false;
        });
      } else {
        setState(() {
          _errorMsg = AppLocalizations.of(context)!.targetNodeNotFound;
          _isLoading = false;
        });
      }
    } catch (e) {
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
    final size = MediaQuery.of(context).size;
    final coverUrl =
        widget.storyData['coverUrl'] ?? 'https://picsum.photos/400/800';

    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0E),
      extendBody: true,
      body: Stack(
        children: [
          Positioned.fill(
            child: Container(color: const Color(0xFF0A0A0E)),
          ),
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.15),
                    Colors.black.withValues(alpha: 0.4),
                    Colors.black.withValues(alpha: 0.75),
                  ],
                ),
              ),
            ),
          ),

          // 2. Content
          _buildBody(isDark),

          Positioned(
            top: MediaQuery.of(context).padding.top + 10,
            left: 16,
            right: 16,
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back_ios_new_rounded,
                        color: Colors.white, size: 20),
                    onPressed: () => Navigator.pop(context),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
                    ),
                    child: Text(
                      widget.storyData['title'] ?? 'İnteraktif Hikaye',
                      style: GoogleFonts.outfit(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
                  ),
                  child: IconButton(
                    icon:
                        const Icon(Icons.refresh_rounded, color: Colors.white),
                    onPressed: _loadRootNode,
                  ),
                ),
              ],
            ).animate().fadeIn(duration: 600.ms).slideY(begin: -0.2),
          ),
        ],
      ),
      bottomNavigationBar: _buildSocialBar(isDark),
    );
  }

  // ==================== SOSYAL BAR (Alt Kısım) ====================
  Widget _buildSocialBar(bool isDark) {
      final l10n = AppLocalizations.of(context)!;
    return Container(
      height: 75,
      margin: EdgeInsets.only(
        left: 20,
        right: 20,
        bottom: MediaQuery.of(context).padding.bottom + 10,
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.7),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.4),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _socialButton(
              icon: _isLiked ? Icons.favorite : Icons.favorite_border,
              label: _likeCount > 0 ? '$_likeCount' : l10n.begen,
              color: _isLiked ? Colors.redAccent : Colors.white70,
              onTap: _toggleLike,
            ),
            _socialButton(
              icon: Icons.chat_bubble_outline_rounded,
              label: _commentCount > 0 ? '$_commentCount' : l10n.yorum,
              color: Colors.white70,
              onTap: _showCommentsSheet,
            ),
            _socialButton(
              icon: Icons.card_giftcard_rounded,
              label: l10n.hediye,
              color: Colors.amberAccent,
              onTap: _showTipDialog,
            ),
            _socialButton(
              icon: Icons.share_rounded,
              label: l10n.paylas,
              color: Colors.white70,
              onTap: () {
                final storyTitle = widget.storyData['title'] ?? l10n.isimsizHikaye;
                Share.share(
                  l10n.interaktifHikayePaylasMetni(storyTitle),
                  subject: storyTitle,
                );
              },
            ),
          ],
        ),
      ),
    ).animate().fadeIn(duration: 800.ms, delay: 400.ms).slideY(begin: 0.5);
  }

  Widget _socialButton(
      {required IconData icon,
      required String label,
      required Color color,
      required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 24, color: color),
            const SizedBox(height: 4),
            Text(label,
                style: GoogleFonts.outfit(
                    fontSize: 11,
                    color: color.withValues(alpha: 0.9),
                    fontWeight: FontWeight.w700)),
          ],
        ),
      ),
    );
  }

  // ==================== BODY ====================
  Widget _buildBody(bool isDark) {
    if (_isLoading) {
      return const Center(
          child: CircularProgressIndicator(color: Colors.orangeAccent));
    }

    if (_errorMsg != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline,
                  size: 60, color: Colors.redAccent),
              const SizedBox(height: 16),
              Text(_errorMsg!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 16, color: Colors.white70)),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white.withValues(alpha: 0.1),
                  foregroundColor: Colors.white,
                  side: BorderSide(color: Colors.white.withValues(alpha: 0.2)),
                ),
                child: Text(AppLocalizations.of(context)!.goBack),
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
          style: const TextStyle(color: Colors.white),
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
        duration: const Duration(milliseconds: 600),
        switchInCurve: Curves.easeInOut,
        switchOutCurve: Curves.easeInOut,
        transitionBuilder: (child, animation) => FadeTransition(
          opacity: animation,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.05),
              end: Offset.zero,
            ).animate(animation),
            child: child,
          ),
        ),
        child: ListView(
          key: ValueKey<String>(_currentNode!.id),
          padding: const EdgeInsets.fromLTRB(20, 80, 20, 150),
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.6),
                borderRadius: BorderRadius.circular(28),
                border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (nodeTitle.isNotEmpty)
                    Text(
                      nodeTitle.toUpperCase(),
                      style: GoogleFonts.outfit(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 2,
                        color: Colors.orangeAccent.shade100,
                      ),
                    ),
                  const SizedBox(height: 16),
                  Text(
                    content.replaceAll('\\n', '\n'),
                    style: GoogleFonts.merriweather(
                      fontSize: 18,
                      height: 1.9,
                      color: Colors.white.withValues(alpha: 0.95),
                      letterSpacing: 0.2,
                    ),
                  ),
                ],
              ),
            )
                .animate()
                .fadeIn(duration: 800.ms)
                .scale(begin: const Offset(0.95, 0.95)),

            const SizedBox(height: 32),

            // 2. Choices Section
            if (isEndNode)
              _buildEndNodeUI(isDark).animate().fadeIn(delay: 400.ms)
            else ...[
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Expanded(
                        child: Divider(color: Colors.white.withValues(alpha: 0.1))),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text(l10n.kaderiniSec, style: GoogleFonts.outfit(
                          fontSize: 11,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 2,
                          color: Colors.white38,
                        ),
                      ),
                    ),
                    Expanded(
                        child: Divider(color: Colors.white.withValues(alpha: 0.1))),
                  ],
                ),
              ).animate().fadeIn(delay: 200.ms),
              const SizedBox(height: 24),
              if (options.isEmpty)
                Center(child: Text(l10n.yolunSonuBelirsiz,
                        style: TextStyle(color: Colors.white54)))
              else
                ...options
                    .asMap()
                    .entries
                    .map((entry) =>
                        _buildOptionButton(entry.value, isDark, entry.key))
                    .toList(),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildOptionButton(Map opt, bool isDark, int index) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: () {
          if (opt['targetNodeId'] != null) {
            _showAdThenNavigate(opt['targetNodeId']);
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                  content: Text(AppLocalizations.of(context)!.optionNotLinked)),
            );
          }
        },
        borderRadius: BorderRadius.circular(20),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 22, horizontal: 24),
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white.withValues(alpha: 0.12), width: 1),
          ),
          child: Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    String.fromCharCode(65 + index),
                    style: GoogleFonts.outfit(
                      fontSize: 12,
                      fontWeight: FontWeight.w900,
                      color: Colors.white70,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  opt['text'] ?? AppLocalizations.of(context)!.notSet,
                  style: GoogleFonts.outfit(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                    color: Colors.white.withValues(alpha: 0.9),
                    height: 1.2,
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
                    color: Colors.white.withValues(alpha: 0.5)),
              ),
            ],
          ),
        ),
      ),
    )
        .animate()
        .fadeIn(duration: 600.ms, delay: (400 + (index * 100)).ms)
        .slideX(begin: 0.1);
  }

  Widget _buildEndNodeUI(bool isDark) {
    return Container(
      padding: const EdgeInsets.all(40),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.orangeAccent.withValues(alpha: 0.25)),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.orangeAccent.withValues(alpha: 0.15),
            Colors.transparent,
          ],
        ),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.orangeAccent.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.auto_awesome_rounded,
                size: 48, color: Colors.orangeAccent),
          ),
          const SizedBox(height: 24),
          Text(
            AppLocalizations.of(context)!.storyEnd.toUpperCase(),
            style: GoogleFonts.outfit(
              fontSize: 24,
              fontWeight: FontWeight.w900,
              letterSpacing: 4,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            AppLocalizations.of(context)!.storyEndSteps(_nodeTransitionCount),
            textAlign: TextAlign.center,
            style: GoogleFonts.outfit(
                fontSize: 14,
                color: Colors.white60,
                fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 40),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _loadRootNode,
              icon: const Icon(Icons.refresh_rounded,
                  color: Colors.black, size: 20),
              label: Text(
                AppLocalizations.of(context)!.playAgainDiff,
                style: GoogleFonts.outfit(
                    color: Colors.black,
                    fontWeight: FontWeight.w800,
                    fontSize: 14),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 18),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
              ),
            ),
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

    setState(() => _isSending = true);

    try {
      // Kullanıcı bilgilerini çek
      final userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(widget.currentUserId)
          .get();
      final userData = userDoc.data() ?? {};

      await FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .collection('comments')
          .add({
        'userId': widget.currentUserId,
        'userName': userData['name'] ?? 'Anonim',
        'userAvatar': userData['photoUrl'] ?? '',
        'text': text,
        'timestamp': FieldValue.serverTimestamp(),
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
          SnackBar(content: Text(l10n.hataE), backgroundColor: Colors.red),
        );
      }
    } finally {
      if (mounted) setState(() => _isSending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return DraggableScrollableSheet(
      initialChildSize: 0.7,
      minChildSize: 0.4,
      maxChildSize: 0.9,
      builder: (ctx, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF0A0A0E) : Colors.white,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            children: [
              // Handle
              Container(
                margin: const EdgeInsets.only(top: 12),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                    color: Colors.grey[400],
                    borderRadius: BorderRadius.circular(2)),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(l10n.commentsTitle, style: GoogleFonts.montserrat(
                        fontWeight: FontWeight.bold, fontSize: 18)),
              ),
              const Divider(height: 1),

              // Yorum listesi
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
                      return const Center(
                          child:
                              CircularProgressIndicator(color: Colors.orange));
                    }
                    final comments = snapshot.data?.docs ?? [];
                    if (comments.isEmpty) {
                        final l10n = AppLocalizations.of(context)!;
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.chat_bubble_outline,
                                size: 48, color: Colors.grey[400]),
                            const SizedBox(height: 12),
                            Text(l10n.henuzYorumYoknilkYorumu, textAlign: TextAlign.center,
                                style: TextStyle(color: Colors.grey[600])),
                          ],
                        ),
                      );
                    }
                    return ListView.builder(
                      controller: scrollController,
                      itemCount: comments.length,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemBuilder: (ctx, i) {
                        final data = comments[i].data() as Map<String, dynamic>;
                        return _buildCommentTile(data, isDark);
                      },
                    );
                  },
                ),
              ),

              // Yorum yazma alanı
              Container(
                padding: EdgeInsets.only(
                  left: 16,
                  right: 8,
                  top: 8,
                  bottom: MediaQuery.of(context).viewInsets.bottom + 8,
                ),
                decoration: BoxDecoration(
                  color: isDark ? Colors.grey[900] : Colors.grey[100],
                  border: Border(
                      top: BorderSide(color: Colors.grey.withValues(alpha: 0.3))),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _commentController,
                        decoration: InputDecoration(
                          hintText: l10n.yorumunuzuYazin,
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20),
                              borderSide: BorderSide.none),
                          filled: true,
                          fillColor: isDark ? Colors.grey[800] : Colors.white,
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 10),
                        ),
                        maxLines: 3,
                        minLines: 1,
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      onPressed: _isSending ? null : _sendComment,
                      icon: _isSending
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(strokeWidth: 2))
                          : const Icon(Icons.send_rounded,
                              color: Colors.orange),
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

  Widget _buildCommentTile(Map<String, dynamic> data, bool isDark) {
    final l10n = AppLocalizations.of(context);
    final timestamp = data['timestamp'] as Timestamp?;
    final timeStr = timestamp != null ? _formatTimeAgo(timestamp.toDate()) : '';

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: Colors.orange.withValues(alpha: 0.2),
            backgroundImage: (data['userAvatar'] ?? '').isNotEmpty
                ? NetworkImage(data['userAvatar'])
                : null,
            child: (data['userAvatar'] ?? '').isEmpty
                ? Text((data['userName'] ?? 'A')[0].toUpperCase(),
                    style: const TextStyle(
                        color: Colors.orange, fontWeight: FontWeight.bold))
                : null,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(data['userName'] ?? (l10n?.anonim ?? 'Anonim'),
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 13)),
                    const SizedBox(width: 8),
                    Text(timeStr,
                        style:
                            TextStyle(fontSize: 10, color: Colors.grey[500])),
                  ],
                ),
                const SizedBox(height: 4),
                Text(data['text'] ?? '',
                    style: TextStyle(
                        fontSize: 14,
                        color: isDark ? Colors.white70 : Colors.black87)),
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
    if (diff.inMinutes < 1) return l10n?.azOnce ?? "Az önce";
    if (diff.inMinutes < 60) return '${diff.inMinutes}m';
    if (diff.inHours < 24) return '${diff.inHours}h';
    if (diff.inDays < 7) return '${diff.inDays}d';
    return '${dateTime.day}/${dateTime.month}/${dateTime.year}';
  }
}
