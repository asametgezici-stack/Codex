import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:vibration/vibration.dart';
import 'package:google_fonts/google_fonts.dart';
import '../services/match_service.dart';
import 'chat/chat_detail_screen.dart';
import 'dart:math' as math;
import 'package:codex_app/gen_l10n/app_localizations.dart';

import '../widgets/match/user_card_widget.dart';
import '../widgets/match/match_dialog.dart';
import '../widgets/match/searching_animation.dart';
import '../widgets/match/match_ad_card.dart';
import '../widgets/match/swipe_overlay_widget.dart';
import '../widgets/match/match_action_buttons.dart';
import 'match/edit_match_profile_screen.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

class MatchScreen extends ConsumerStatefulWidget {
  final bool isTourMode;
  const MatchScreen({super.key, this.isTourMode = false});

  @override
  ConsumerState<MatchScreen> createState() => _MatchScreenState();
}

class _MatchScreenState extends ConsumerState<MatchScreen>
    with TickerProviderStateMixin {
  final CardSwiperController _controller = CardSwiperController();
  final MatchService _matchService = MatchService();
  String get currentUserId => FirebaseAuth.instance.currentUser?.uid ?? "";

  List<Map<String, dynamic>> _candidates = [];
  bool _isLoading = true;
  bool _isMatchActive = false;
  String _selectedGenderPreference = "Herkes";
  double _maxDistanceKm = 100.0;
  bool _isDisposed = false;
  late AnimationController _matchAnimationController;
  late AnimationController _pulseAnimationController;
  late Animation<double> _pulseAnimation;
  int _remainingSwipes = 20;
  int _currentIndex = 0;
  Key _swiperKey = UniqueKey();

  @override
  void initState() {
    super.initState();
    _checkStatusAndLoad();
    _matchAnimationController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1200));
    _pulseAnimationController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1500))..repeat(reverse: true);
    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.08).animate(
      CurvedAnimation(parent: _pulseAnimationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _isDisposed = true;
    _matchAnimationController.dispose();
    _pulseAnimationController.dispose();
    super.dispose();
  }

  Future<void> _checkStatusAndLoad() async {
    final uid = currentUserId;
    if (_isDisposed || uid.isEmpty) return;
    try {
      final doc =
          await FirebaseFirestore.instance.collection('users').doc(uid).get();
      if (_isDisposed || !doc.exists) return;
      final isActive = doc.data()?['isMatchActive'] ?? false;
      if (mounted) {
        setState(() {
          _isMatchActive = isActive;
        });
      }
      if (isActive) {
        _loadCandidates();
      } else if (mounted) setState(() => _isLoading = false);
    } catch (e) {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _loadCandidates() async {
    if (mounted) setState(() => _isLoading = true);
    final l10n = AppLocalizations.of(context)!;
    try {
      final users = await _matchService.getPotentialMatches(
          l10n: l10n,
          genderPreference: _selectedGenderPreference,
          maxDistanceKm: _maxDistanceKm);
      if (_isDisposed) return;
      List<Map<String, dynamic>> mixedList = [];
      for (int i = 0; i < users.length; i++) {
        mixedList.add(users[i]);
        if ((i + 1) % 5 == 0) mixedList.add({'isAd': true, 'uid': 'ad_$i'});
      }
      if (mounted) {
        setState(() {
          _candidates = mixedList;
          _isLoading = false;
          _currentIndex = 0;
          _swiperKey = UniqueKey();
        });
      }
    } catch (e) {
      debugPrint("Load candidates error: $e");
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  void _toggleMatchMode(bool value) async {
    if (mounted) setState(() => _isLoading = true);
    try {
      await _matchService.setMatchStatus(value);
      if (_isDisposed) return;
      if (mounted) {
        setState(() {
          _isMatchActive = value;
        });
        if (value) {
          _loadCandidates();
        } else {
          setState(() => _isLoading = false);
        }
      }
    } catch (e) {
      debugPrint("Toggle match mode error: $e");
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.errorOccurred(e.toString()))),
        );
      }
    }
  }

  void _showFilterDialog() {
    final l10n = AppLocalizations.of(context)!;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    String tempGender = _selectedGenderPreference;
    double tempDistance = _maxDistanceKm;
    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          backgroundColor: isDarkMode
              ? const Color(0xFF131324).withValues(alpha: 0.95)
              : Colors.white.withValues(alpha: 0.95),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
            side: BorderSide(
              color: isDarkMode
                  ? Colors.white.withValues(alpha: 0.12)
                  : Colors.black.withValues(alpha: 0.08),
            ),
          ),
          title: Text(
            l10n.filter,
            style: GoogleFonts.outfit(
              color: isDarkMode ? Colors.white : Colors.black87,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.gender,
                style: GoogleFonts.outfit(
                  fontWeight: FontWeight.bold,
                  color: isDarkMode ? Colors.white60 : Colors.black54,
                ),
              ),
              RadioListTile<String>(
                title: Text(l10n.matchEveryone,
                    style: GoogleFonts.outfit(
                        color: isDarkMode ? Colors.white70 : Colors.black87)),
                value: "Herkes",
                groupValue: tempGender,
                activeColor: const Color(0xFF7C4DFF),
                onChanged: (val) => setState(() => tempGender = val!),
                contentPadding: EdgeInsets.zero,
              ),
              RadioListTile<String>(
                title: Text(l10n.woman,
                    style: GoogleFonts.outfit(
                        color: isDarkMode ? Colors.white70 : Colors.black87)),
                value: "Kadın",
                groupValue: tempGender,
                activeColor: const Color(0xFF7C4DFF),
                onChanged: (val) => setState(() => tempGender = val!),
                contentPadding: EdgeInsets.zero,
              ),
              RadioListTile<String>(
                title: Text(l10n.man,
                    style: GoogleFonts.outfit(
                        color: isDarkMode ? Colors.white70 : Colors.black87)),
                value: "Erkek",
                groupValue: tempGender,
                activeColor: const Color(0xFF7C4DFF),
                onChanged: (val) => setState(() => tempGender = val!),
                contentPadding: EdgeInsets.zero,
              ),
              Divider(
                color: isDarkMode
                    ? Colors.white.withValues(alpha: 0.1)
                    : Colors.black.withValues(alpha: 0.1),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    l10n.maxDistance,
                    style: GoogleFonts.outfit(
                      fontWeight: FontWeight.bold,
                      color: isDarkMode ? Colors.white60 : Colors.black54,
                    ),
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFF7C4DFF).withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      "${tempDistance.round()} ${l10n.km}",
                      style: GoogleFonts.outfit(
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF7C4DFF),
                      ),
                    ),
                  ),
                ],
              ),
              SliderTheme(
                data: SliderTheme.of(context).copyWith(
                  activeTrackColor: const Color(0xFF7C4DFF),
                  inactiveTrackColor: isDarkMode
                      ? Colors.white.withValues(alpha: 0.1)
                      : Colors.black.withValues(alpha: 0.1),
                  thumbColor: const Color(0xFF7C4DFF),
                  overlayColor: const Color(0xFF7C4DFF).withValues(alpha: 0.2),
                ),
                child: Slider(
                  value: tempDistance,
                  min: 10,
                  max: 500,
                  divisions: 49,
                  label: "${tempDistance.round()} km",
                  onChanged: (val) => setState(() => tempDistance = val),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(
                l10n.cancel.toUpperCase(),
                style: GoogleFonts.outfit(
                  color: isDarkMode ? Colors.white60 : Colors.black54,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                gradient: const LinearGradient(
                  colors: [Color(0xFF7C4DFF), Color(0xFFDD2476)],
                ),
              ),
              child: ElevatedButton(
                onPressed: () {
                  this.setState(() {
                    _selectedGenderPreference = tempGender;
                    _maxDistanceKm = tempDistance;
                  });
                  Navigator.pop(ctx);
                  _loadCandidates();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                ),
                child: Text(
                  l10n.apply,
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showMatchDialog(Map<String, dynamic> user) async {
    if (_isDisposed || !mounted) return;
    final l10n = AppLocalizations.of(context)!;
    _matchAnimationController.forward(from: 0.0);
    if (await Vibration.hasVibrator() == true) {
      Vibration.vibrate(
          pattern: [0, 300, 100, 300], intensities: [0, 255, 0, 255]);
    }
    showDialog(
        context: context,
        barrierDismissible: false,
        builder: (ctx) => MatchDialog(
              user: user,
              maskName: _maskName,
              animationController: _matchAnimationController,
              l10n: l10n,
              onContinue: () => Navigator.pop(ctx),
              onSendMessage: () {
                Navigator.pop(ctx);
                final chatId = _getChatId(currentUserId, user['uid']);
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (c) => ChatDetailScreen(
                            chatId: chatId,
                            otherUserId: user['uid'],
                            otherUserName: user['name'] ?? l10n.defaultUserName,
                            otherUserImg: user['profilePic'] ??
                                "https://picsum.photos/150")));
              },
            ));
  }

  String _maskName(String fullName) {
    List<String> parts = fullName.trim().split(' ');
    if (parts.isEmpty || parts[0].isEmpty) return fullName;
    if (parts.length < 2) return parts[0];
    String firstName =
        parts[0][0].toUpperCase() + parts[0].substring(1).toLowerCase();
    String lastNameInitial =
        parts.last.isNotEmpty ? parts.last[0].toUpperCase() : "";
    return "$firstName $lastNameInitial.";
  }

  String _getChatId(String user1, String user2) {
    List<String> ids = [user1, user2];
    ids.sort();
    return ids.join("_");
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          l10n.matchScreenTitle,
          style: GoogleFonts.outfit(
            color: isDarkMode ? Colors.white : Colors.black87,
            fontWeight: FontWeight.w800,
            fontSize: 22,
            letterSpacing: -0.5,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(
              Icons.person_outline_rounded,
              color: isDarkMode ? Colors.white70 : Colors.black54,
            ),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (c) => const EditMatchProfileScreen()),
            ).then((_) => _checkStatusAndLoad()),
            tooltip: l10n.profile,
          ),
          if (_isMatchActive)
            IconButton(
                icon: Icon(
                  Icons.filter_list,
                  color: isDarkMode ? Colors.white70 : Colors.black54,
                ),
                onPressed: _showFilterDialog,
                tooltip: l10n.filter),
          Switch(
            value: _isMatchActive,
            activeTrackColor: const Color(0xFF7C4DFF).withValues(alpha: 0.4),
            activeColor: const Color(0xFF7C4DFF),
            onChanged: _toggleMatchMode,
          ),
        ],
      ),
      body: _buildBackground(
        context,
        child: SafeArea(
          child: !_isMatchActive
              ? _buildOptInScreen(l10n)
              : _isLoading
                  ? const Center(child: SearchingAnimation())
                  : _candidates.isEmpty
                      ? _buildNoCandidates(l10n)
                      : _buildSwipeInterface(),
        ),
      ),
    );
  }

  Widget _buildBackground(BuildContext context, {required Widget child}) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: isDarkMode
              ? [const Color(0xFF0D0D1A), const Color(0xFF0A0A14)]
              : [Colors.grey.shade50, const Color(0xFFEDEEF0)],
        ),
      ),
      child: Stack(
        children: [
          const CrystalParticlesBackground(), // Cinematic floating particle glow!
          child,
        ],
      ),
    );
  }

  Widget _buildOptInScreen(AppLocalizations l10n) {
      final l10n = AppLocalizations.of(context)!;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(30),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
              decoration: BoxDecoration(
                color: isDarkMode ? Colors.black.withValues(alpha: 0.35) : Colors.white.withValues(alpha: 0.75),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                  color: isDarkMode ? Colors.white.withValues(alpha: 0.1) : Colors.black.withValues(alpha: 0.05),
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: isDarkMode ? Colors.black38 : Colors.grey.withValues(alpha: 0.1),
                    blurRadius: 30,
                    offset: const Offset(0, 15),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Pulsating glowing heart animation
                  ScaleTransition(
                    scale: _pulseAnimation,
                    child: Container(
                      padding: const EdgeInsets.all(28),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            const Color(0xFF7C4DFF).withValues(alpha: 0.25),
                            const Color(0xFFDD2476).withValues(alpha: 0.15),
                          ],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF7C4DFF).withValues(alpha: 0.35),
                            blurRadius: 30,
                            spreadRadius: 8,
                          ),
                        ],
                      ),
                      child: ShaderMask(
                        shaderCallback: (bounds) => const LinearGradient(
                          colors: [Color(0xFF7C4DFF), Color(0xFFDD2476)],
                        ).createShader(bounds),
                        child: const Icon(
                          Icons.favorite_rounded,
                          size: 74,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  Text(
                    l10n.matchModeClosed,
                    style: GoogleFonts.outfit(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -0.5,
                      color: isDarkMode ? Colors.white : Colors.black87,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    l10n.matchModeDesc,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.outfit(
                      color: isDarkMode ? Colors.white60 : Colors.black54,
                      fontSize: 14,
                      height: 1.45,
                    ),
                  ),
                  const SizedBox(height: 38),
                  // Premium gradient button
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      gradient: const LinearGradient(
                        colors: [Color(0xFF7C4DFF), Color(0xFFDD2476)],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFDD2476).withValues(alpha: 0.45),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: ElevatedButton(
                      onPressed: () => _toggleMatchMode(true),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 44,
                          vertical: 16,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.favorite, color: Colors.white, size: 18),
                          const SizedBox(width: 8),
                          Text(
                            l10n.startMatching,
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontWeight: FontWeight.w900,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSwipeInterface() {
    final l10n = AppLocalizations.of(context)!;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Column(children: [
      // Daily Swipe Progress Bar
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                const Icon(Icons.bolt_rounded, color: Colors.pinkAccent, size: 14),
                const SizedBox(width: 4),
                Text(
                  l10n.dailySwipesRemaining(_remainingSwipes),
                  style: GoogleFonts.outfit(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    color: Colors.grey.shade500,
                  ),
                ),
              ],
            ),
            SizedBox(
              width: 80,
              height: 4,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(2),
                child: LinearProgressIndicator(
                  value: _remainingSwipes / 20.0,
                  backgroundColor: isDarkMode ? Colors.white.withValues(alpha: 0.05) : Colors.black.withValues(alpha: 0.03),
                  valueColor: const AlwaysStoppedAnimation<Color>(Colors.pinkAccent),
                ),
              ),
            ),
          ],
        ),
      ),
      Expanded(
          child: CardSwiper(
        key: _swiperKey,
        controller: _controller,
        cardsCount: _candidates.length,
        numberOfCardsDisplayed: math.min(_candidates.length, 3),
        scale: 0.9,
        backCardOffset: const Offset(0, 50),
        duration: const Duration(milliseconds: 350),
        onSwipe: (previousIndex, currentIndex, direction) {
          final item = _candidates[previousIndex];
          if (_isDisposed) return true;
          if (item['isAd'] == true) {
            if (currentIndex == null) setState(() => _candidates = []);
            return true;
          }
          setState(() {
            if (_remainingSwipes > 0) _remainingSwipes--;
          });
          if (direction == CardSwiperDirection.right) {
            HapticFeedback.mediumImpact();
            _handleSwipe(item, isLike: true);
          } else if (direction == CardSwiperDirection.left) {
            HapticFeedback.lightImpact();
            _handleSwipe(item, isLike: false);
          } else if (direction == CardSwiperDirection.top) {
            HapticFeedback.heavyImpact();
            _handleSwipe(item, isLike: true, isSuperLike: true);
          }
          if (currentIndex == null) setState(() => _candidates = []);
          return true;
        },
        cardBuilder: (context, index, x, y) {
          if (index < 0 || index >= _candidates.length) return const SizedBox.shrink();

          final item = _candidates[index];
          if (item['isAd'] == true) return const MatchAdCard();
          return Stack(children: [
            UserCardWidget(user: item),
            SwipeOverlayWidget(x: x.toDouble(), y: y.toDouble())
          ]);
        },
      )),
      MatchActionButtons(
          controller: _controller,
          onUndo: () {
            _controller.undo();
            _matchService.undoSwipe();
            setState(() {
              if (_remainingSwipes < 20) _remainingSwipes++;
            });
          }),
    ]);
  }

  void _handleSwipe(Map<String, dynamic> item,
      {required bool isLike, bool isSuperLike = false}) async {
    final l10n = AppLocalizations.of(context)!;
    try {
      bool isMatch = await _matchService.swipeUser(
          targetUserId: item['uid'],
          isLike: isLike,
          isSuperLike: isSuperLike,
          initialMessage: l10n.newMatchGreeting);
      if (mounted && isMatch && !_isDisposed) _showMatchDialog(item);
    } catch (e) {
      if (!mounted) return;
      _controller.undo();
      String errorMsg = e.toString();
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(errorMsg.contains("limit_reached")
              ? l10n.swipeLimitReached
              : l10n.insufficientCoinsForSuperLike),
          backgroundColor: errorMsg.contains("limit_reached")
              ? Colors.redAccent
              : Colors.orange));
    }
  }

  Widget _buildNoCandidates(AppLocalizations l10n) {
      final l10n = AppLocalizations.of(context)!;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    String message = _selectedGenderPreference != "Herkes"
        ? l10n.noMatchesFilter(
            _selectedGenderPreference == "Kadın" ? l10n.woman : l10n.man)
        : l10n.noMatchesLeft;
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isDarkMode
                  ? Colors.white.withValues(alpha: 0.05)
                  : Colors.black.withValues(alpha: 0.05),
              border: Border.all(
                color: isDarkMode
                    ? Colors.white.withValues(alpha: 0.08)
                    : Colors.black.withValues(alpha: 0.05),
              ),
            ),
            child: ShaderMask(
              shaderCallback: (bounds) => const LinearGradient(
                colors: [Color(0xFF7C4DFF), Color(0xFFDD2476)],
              ).createShader(bounds),
              child: const Icon(
                Icons.replay_circle_filled_rounded,
                size: 60,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Text(
              message,
              textAlign: TextAlign.center,
              style: GoogleFonts.outfit(
                fontSize: 16,
                color: isDarkMode ? Colors.white70 : Colors.black87,
                height: 1.5,
              ),
            ),
          ),
          const SizedBox(height: 30),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
              gradient: const LinearGradient(
                colors: [Color(0xFF7C4DFF), Color(0xFFDD2476)],
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFDD2476).withValues(alpha: 0.3),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: ElevatedButton.icon(
              onPressed: () async {
                if (mounted && !_isDisposed) setState(() => _isLoading = true);
                await _matchService.resetSwipes();
                _loadCandidates();
              },
              icon: const Icon(Icons.refresh_rounded, color: Colors.white),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                shadowColor: Colors.transparent,
                padding:
                    const EdgeInsets.symmetric(horizontal: 30, vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              label: Text(
                l10n.resetHistory,
                style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════
// ─── Crystal Particles Background ──────────────
// ═══════════════════════════════════════════════
class CrystalParticlesBackground extends StatefulWidget {
  const CrystalParticlesBackground({super.key});

  @override
  State<CrystalParticlesBackground> createState() => _CrystalParticlesBackgroundState();
}

class _CrystalParticlesBackgroundState extends State<CrystalParticlesBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<ParticleModel> _particles = [];
  final math.Random _random = math.Random();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat();

    // Create 15 floating particles
    for (int i = 0; i < 15; i++) {
      _particles.add(ParticleModel(
        x: _random.nextDouble(),
        y: _random.nextDouble(),
        speed: 0.02 + _random.nextDouble() * 0.03,
        size: 3.0 + _random.nextDouble() * 8.0,
        opacity: 0.1 + _random.nextDouble() * 0.3,
        angle: _random.nextDouble() * math.pi * 2,
      ));
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return CustomPaint(
          painter: ParticlePainter(
            particles: _particles,
            progress: _controller.value,
            isDark: isDark,
          ),
          child: const SizedBox.expand(),
        );
      },
    );
  }
}

class ParticleModel {
  double x;
  double y;
  double speed;
  double size;
  double opacity;
  double angle;

  ParticleModel({
    required this.x,
    required this.y,
    required this.speed,
    required this.size,
    required this.opacity,
    required this.angle,
  });
}

class ParticlePainter extends CustomPainter {
  final List<ParticleModel> particles;
  final double progress;
  final bool isDark;

  ParticlePainter({
    required this.particles,
    required this.progress,
    required this.isDark,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;

    for (var p in particles) {
      double currentY = p.y - (progress * p.speed);
      if (currentY < 0) currentY += 1.0;

      double currentX = p.x + math.sin(progress * math.pi * 2 + p.angle) * 0.05;

      final double px = currentX * size.width;
      final double py = currentY * size.height;

      paint.color = (isDark ? const Color(0xFF7C4DFF) : const Color(0xFFDD2476))
          .withValues(alpha: p.opacity);
      canvas.drawCircle(Offset(px, py), p.size, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

