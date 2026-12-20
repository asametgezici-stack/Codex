import 'package:audioplayers/audioplayers.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:share_plus/share_plus.dart';
import '../../models/story_teaser.dart';
import '../services/notification_service.dart';
import '../theme/mobile_folio_theme.dart';
import '../utils/category_helper.dart';
import '../widgets/auth/login_dialog.dart';
import '../widgets/common/codex_cached_image.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/teaser/friend_selection_sheet.dart';
import '../widgets/teaser/teaser_comments_sheet.dart';
import 'public_profile_screen.dart';
import 'story_detail_screen.dart';

class _StoryTeaserMeta {
  final int? readingMinutes;
  final String? category;
  const _StoryTeaserMeta({this.readingMinutes, this.category});
}

class TeaserDetailScreen extends StatefulWidget {
  final List<StoryTeaser> initialTeasers;
  final int initialIndex;

  const TeaserDetailScreen({
    super.key,
    required this.initialTeasers,
    required this.initialIndex,
  });

  @override
  State<TeaserDetailScreen> createState() => _TeaserDetailScreenState();
}

class _TeaserDetailScreenState extends State<TeaserDetailScreen> {
  late PageController _pageController;
  late List<StoryTeaser> _teasers;
  bool _isLoadingMore = false;
  bool _hasMoreGlobal = true;
  DocumentSnapshot? _lastGlobalDoc;

  // --- Batched Page-Level State (Eliminates per-card 4x N+1 .get() calls!) ---
  final Set<String> _savedIds = {};
  final Set<String> _followingIds = {};
  final Set<String> _likedIds = {};
  final Set<String> _checkedLikeIds = {};
  final Set<String> _boostedIds = {};
  final Map<String, int> _likesCountOverrides = {};
  final Map<String, _StoryTeaserMeta> _storyMetaCache = {};
  bool _sessionUserCollectionsLoaded = false;

  // --- Batched Dwell Telemetry (`flushTeaserViews`) ---
  late int _currentIndex;
  late DateTime _pageEnteredAt;
  final Map<String, int> _pendingViewDwellMs = {};
  final Set<String> _flushedViewIds = {};

  // --- Double-tap Heart Animation ---
  String? _heartAnimatingTeaserId;

  // --- Optional Audio Teaser Clip Playback ---
  final AudioPlayer _audioPlayer = AudioPlayer();
  String? _playingTeaserId;
  bool _audioPlaying = false;

  @override
  void initState() {
    super.initState();
    _teasers = List.from(widget.initialTeasers);
    _currentIndex = widget.initialIndex.clamp(
      0,
      _teasers.isEmpty ? 0 : _teasers.length - 1,
    );
    _pageController = PageController(initialPage: _currentIndex);
    _pageEnteredAt = DateTime.now();

    _audioPlayer.onPlayerComplete.listen((_) {
      if (mounted) {
        setState(() {
          _audioPlaying = false;
          _playingTeaserId = null;
        });
      }
    });

    _hydratePageState(_teasers);
  }

  @override
  void dispose() {
    _recordCurrentPageDwell();
    _flushPendingViews(force: true);
    _audioPlayer.dispose();
    _pageController.dispose();
    super.dispose();
  }

  /// BILLING-SAFE:
  /// 1) Loads `saved_teasers` and `following` ONCE per session (2 queries total instead of 2xN).
  /// 2) Batch-fetches unique `stories` metadata via chunked `whereIn` (1 query per 10 stories instead of N).
  /// 3) Checks likes once per newly loaded batch (cached in `_checkedLikeIds` so swipe-back = 0 reads).
  Future<void> _hydratePageState(List<StoryTeaser> batch) async {
    if (batch.isEmpty) return;
    final db = FirebaseFirestore.instance;
    final uid = FirebaseAuth.instance.currentUser?.uid;

    final futures = <Future<void>>[];

    if (uid != null && !_sessionUserCollectionsLoaded) {
      _sessionUserCollectionsLoaded = true;
      futures.add(
        db
            .collection('users')
            .doc(uid)
            .collection('saved_teasers')
            .limit(60)
            .get()
            .then((snap) {
          for (final d in snap.docs) {
            _savedIds.add(d.id);
          }
        }).catchError((_) {}),
      );
      futures.add(
        db
            .collection('users')
            .doc(uid)
            .collection('following')
            .limit(80)
            .get()
            .then((snap) {
          for (final d in snap.docs) {
            _followingIds.add(d.id);
          }
        }).catchError((_) {}),
      );
    }

    // Batch story metadata (category + reading time) via chunked whereIn (size 10)
    final uncachedStoryIds = batch
        .map((t) => (t.storyId ?? '').trim())
        .where((id) => id.isNotEmpty && !_storyMetaCache.containsKey(id))
        .toSet()
        .toList();

    for (var i = 0; i < uncachedStoryIds.length; i += 10) {
      final chunk = uncachedStoryIds.sublist(
        i,
        (i + 10 > uncachedStoryIds.length) ? uncachedStoryIds.length : i + 10,
      );
      futures.add(
        db
            .collection('stories')
            .where(FieldPath.documentId, whereIn: chunk)
            .get()
            .then((snap) {
          for (final doc in snap.docs) {
            final data = doc.data();
            final stats = data['stats'] as Map<String, dynamic>?;
            final totalWords = ((stats?['totalWords'] as num?) ?? 0).toInt();
            final rawCat = data['category']?.toString();
            final rawCats = data['categories'];
            String? cat;
            if (rawCat != null && rawCat.isNotEmpty) {
              cat = rawCat;
            } else if (rawCats is List && rawCats.isNotEmpty) {
              cat = rawCats.first.toString();
            }
            _storyMetaCache[doc.id] = _StoryTeaserMeta(
              readingMinutes: totalWords > 0 ? (totalWords / 200).ceil() : null,
              category: cat,
            );
          }
        }).catchError((_) {}),
      );
    }

    // Check likes ONCE per newly loaded page (never repeated per card build)
    if (uid != null) {
      final uncheckedTeasers = batch
          .map((t) => t.id)
          .where((id) => id.isNotEmpty && !_checkedLikeIds.contains(id))
          .take(15)
          .toList();
      for (final id in uncheckedTeasers) {
        _checkedLikeIds.add(id);
      }
      if (uncheckedTeasers.isNotEmpty) {
        futures.add(
          Future.wait(
            uncheckedTeasers.map(
              (id) => db
                  .collection('story_teasers')
                  .doc(id)
                  .collection('likes')
                  .doc(uid)
                  .get()
                  .then((snap) {
                if (snap.exists) _likedIds.add(id);
              }).catchError((_) {}),
            ),
          ).then((_) {}),
        );
      }
    }

    await Future.wait(futures);
    if (mounted) setState(() {});
  }

  void _recordCurrentPageDwell() {
    if (_currentIndex < 0 || _currentIndex >= _teasers.length) return;
    final teaser = _teasers[_currentIndex];
    final id = teaser.id.trim();
    if (id.isEmpty || _flushedViewIds.contains(id)) return;
    final dwellMs = DateTime.now()
        .difference(_pageEnteredAt)
        .inMilliseconds
        .clamp(0, 600000);
    final prev = _pendingViewDwellMs[id] ?? 0;
    _pendingViewDwellMs[id] = prev + dwellMs;
  }

  void _flushPendingViews({bool force = false}) {
    if (_pendingViewDwellMs.isEmpty) return;
    if (!force && _pendingViewDwellMs.length < 5) return;

    final entries = _pendingViewDwellMs.entries.take(30).toList();
    final ids = entries.map((e) => e.key).toList();
    final viewsPayload = entries
        .map((e) => {'teaserId': e.key, 'dwellMs': e.value})
        .toList();

    for (final id in ids) {
      _pendingViewDwellMs.remove(id);
      _flushedViewIds.add(id);
    }

    FirebaseFunctions.instanceFor(region: 'us-central1')
        .httpsCallable('flushTeaserViews')
        .call({
      'teaserIds': ids,
      'views': viewsPayload,
    }).then((_) {}, onError: (_) {});
  }

  Future<void> _fetchGlobalTeasers() async {
    if (_isLoadingMore || !_hasMoreGlobal) return;
    setState(() => _isLoadingMore = true);

    try {
      Query<Map<String, dynamic>> query = FirebaseFirestore.instance
          .collection('story_teasers')
          .orderBy('createdAt', descending: true)
          .limit(10);

      if (_lastGlobalDoc != null) {
        query = query.startAfterDocument(_lastGlobalDoc!);
      }

      final snapshot = await query.get();
      if (snapshot.docs.isEmpty) {
        if (mounted) {
          setState(() {
            _hasMoreGlobal = false;
            _isLoadingMore = false;
          });
        }
        return;
      }

      _lastGlobalDoc = snapshot.docs.last;
      final existingIds = _teasers.map((e) => e.id).toSet();
      final newTeasers = <StoryTeaser>[];
      for (final doc in snapshot.docs) {
        final data = doc.data();
        if (data['moderationHidden'] == true) continue;
        if (data['isBoosted'] == true) _boostedIds.add(doc.id);
        final parsed = StoryTeaser.fromFirestore(doc);
        if (!existingIds.contains(parsed.id)) {
          newTeasers.add(parsed);
        }
      }

      if (mounted) {
        setState(() {
          _teasers.addAll(newTeasers);
          _isLoadingMore = false;
          if (snapshot.docs.length < 10) _hasMoreGlobal = false;
        });
      }
      if (newTeasers.isNotEmpty) {
        await _hydratePageState(newTeasers);
      }
    } catch (e) {
      debugPrint('Error fetching global teasers: $e');
      if (mounted) setState(() => _isLoadingMore = false);
    }
  }

  Future<void> _toggleAudio(StoryTeaser teaser) async {
    final url = (teaser.backgroundAudioUrl ?? '').trim();
    if (url.isEmpty) return;
    try {
      if (_playingTeaserId == teaser.id && _audioPlaying) {
        await _audioPlayer.pause();
        if (mounted) setState(() => _audioPlaying = false);
      } else {
        await _audioPlayer.stop();
        await _audioPlayer.play(UrlSource(url));
        if (mounted) {
          setState(() {
            _playingTeaserId = teaser.id;
            _audioPlaying = true;
          });
        }
      }
    } catch (e) {
      debugPrint('Audio teaser play error: $e');
    }
  }

  Future<void> _toggleLike(StoryTeaser teaser) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      await LoginDialog.show(context);
      return;
    }

    final currentlyLiked = _likedIds.contains(teaser.id);
    final currentCount = _likesCountOverrides[teaser.id] ?? teaser.likesCount;

    setState(() {
      if (currentlyLiked) {
        _likedIds.remove(teaser.id);
        _likesCountOverrides[teaser.id] =
            currentCount > 0 ? currentCount - 1 : 0;
      } else {
        _likedIds.add(teaser.id);
        _likesCountOverrides[teaser.id] = currentCount + 1;
      }
    });

    final teaserRef =
        FirebaseFirestore.instance.collection('story_teasers').doc(teaser.id);
    final likeRef = teaserRef.collection('likes').doc(user.uid);
    try {
      if (!currentlyLiked) {
        await likeRef.set({'timestamp': FieldValue.serverTimestamp()});
        await teaserRef.update({'likesCount': FieldValue.increment(1)});
      } else {
        await likeRef.delete();
        await teaserRef.update({'likesCount': FieldValue.increment(-1)});
      }
    } catch (_) {}
  }

  void _onDoubleTap(StoryTeaser teaser) {
    if (!_likedIds.contains(teaser.id)) {
      _toggleLike(teaser);
    }
    setState(() => _heartAnimatingTeaserId = teaser.id);
    Future.delayed(const Duration(milliseconds: 900), () {
      if (mounted && _heartAnimatingTeaserId == teaser.id) {
        setState(() => _heartAnimatingTeaserId = null);
      }
    });
  }

  Future<void> _toggleSave(StoryTeaser teaser) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      await LoginDialog.show(context);
      return;
    }
    final l10n = AppLocalizations.of(context)!;
    final currentlySaved = _savedIds.contains(teaser.id);

    setState(() {
      if (currentlySaved) {
        _savedIds.remove(teaser.id);
      } else {
        _savedIds.add(teaser.id);
      }
    });

    try {
      final docRef = FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .collection('saved_teasers')
          .doc(teaser.id);
      if (currentlySaved) {
        await docRef.delete();
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(l10n.postUnsaved),
              duration: const Duration(seconds: 1),
            ),
          );
        }
      } else {
        await docRef.set({
          ...teaser.toMap(),
          'savedAt': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(l10n.postSaved),
              duration: const Duration(seconds: 1),
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          if (currentlySaved) {
            _savedIds.add(teaser.id);
          } else {
            _savedIds.remove(teaser.id);
          }
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.error(e.toString()))),
        );
      }
    }
  }

  Future<void> _toggleFollow(StoryTeaser teaser) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      await LoginDialog.show(context);
      return;
    }
    if (user.uid == teaser.authorId) return;
    final l10n = AppLocalizations.of(context)!;
    final currentlyFollowing = _followingIds.contains(teaser.authorId);

    setState(() {
      if (currentlyFollowing) {
        _followingIds.remove(teaser.authorId);
      } else {
        _followingIds.add(teaser.authorId);
      }
    });

    try {
      await NotificationService.toggleFollow(
        targetUserId: teaser.authorId,
        isFollowing: currentlyFollowing,
        l10n: l10n,
      );
    } catch (e) {
      if (mounted) {
        setState(() {
          if (currentlyFollowing) {
            _followingIds.add(teaser.authorId);
          } else {
            _followingIds.remove(teaser.authorId);
          }
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.error(e.toString()))),
        );
      }
    }
  }

  /// 1-Tap Tip Author (`sendTip` in `us-central1`)
  Future<void> _openTipSheet(StoryTeaser teaser) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      await LoginDialog.show(context);
      return;
    }
    if (user.uid == teaser.authorId) return;

    final l10n = AppLocalizations.of(context)!;
    const tDark = FolioTokens.dark;
    int selectedAmount = 25;
    bool sending = false;
    const amounts = [10, 25, 50, 100];

    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => Container(
          padding: EdgeInsets.fromLTRB(
            20,
            14,
            20,
            MediaQuery.of(ctx).padding.bottom + 20,
          ),
          decoration: BoxDecoration(
            color: tDark.surfaceCard,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(FolioMetrics.outerRadius),
            ),
            border: Border.all(color: tDark.borderSubtle),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 38,
                height: 4,
                decoration: BoxDecoration(
                  color: tDark.borderSubtle,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                l10n.webSendTipAuthor,
                style: FolioTypography.display(
                  color: tDark.inkPrimary,
                  fontSize: 18,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                teaser.authorName ?? l10n.unknown,
                style: FolioTypography.body(
                  color: tDark.inkSecondary,
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: amounts.map((amt) {
                  final picked = selectedAmount == amt;
                  return Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: GestureDetector(
                        onTap: () {
                          HapticFeedback.selectionClick();
                          setModalState(() => selectedAmount = amt);
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 160),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: picked
                                ? tDark.signalCoral.withValues(alpha: 0.18)
                                : tDark.surfaceElevated,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: picked
                                  ? tDark.signalCoral
                                  : tDark.borderSubtle,
                              width: picked ? 1.5 : 1,
                            ),
                          ),
                          child: Column(
                            children: [
                              Text(
                                '$amt',
                                style: FolioTypography.display(
                                  color: picked
                                      ? tDark.signalCoral
                                      : tDark.inkPrimary,
                                  fontSize: 16,
                                ),
                              ),
                              Text(
                                l10n.coin,
                                style: FolioTypography.mono(
                                  color: tDark.inkMuted,
                                  fontSize: 9.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FolioTactileButton(
                  label: l10n.webSendTipAmount(selectedAmount.toString()),
                  leadingIcon: Icons.bolt_rounded,
                  variant: FolioButtonVariant.primaryCoral,
                  phase: sending
                      ? FolioButtonPhase.loading
                      : FolioButtonPhase.idle,
                  onPressed: sending
                      ? null
                      : () async {
                          setModalState(() => sending = true);
                          try {
                            final res = await FirebaseFunctions.instanceFor(
                              region: 'us-central1',
                            ).httpsCallable('sendTip').call({
                              'authorId': teaser.authorId,
                              'amount': selectedAmount,
                              'storyId': teaser.storyId ?? '',
                              'storyTitle': teaser.storyTitle ?? "Cody's",
                              'chapterTitle': "Cody's",
                            });
                            final d = (res.data as Map?) ?? {};
                            if (!mounted) return;
                            if (d['success'] == true) {
                              if (ctx.mounted) Navigator.pop(ctx);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    l10n.webTipSentAuthor(
                                      selectedAmount.toString(),
                                      teaser.authorName ?? l10n.author,
                                    ),
                                  ),
                                  backgroundColor: tDark.statusSuccess,
                                ),
                              );
                            } else {
                              setModalState(() => sending = false);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    d['error'] == 'INSUFFICIENT_FUNDS'
                                        ? l10n.insufficientCoins
                                        : l10n.tipFailed,
                                  ),
                                  backgroundColor: tDark.statusWarning,
                                ),
                              );
                            }
                          } catch (_) {
                            if (ctx.mounted) {
                              setModalState(() => sending = false);
                            }
                            if (mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(l10n.tipFailed),
                                  backgroundColor: tDark.statusDanger,
                                ),
                              );
                            }
                          }
                        },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Owner Boost (`purchaseGrowthItem` with `itemType: 'teaser_boost'`)
  Future<void> _openBoostSheet(StoryTeaser teaser) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null || user.uid != teaser.authorId) return;

    final l10n = AppLocalizations.of(context)!;
    const tDark = FolioTokens.dark;
    String selectedDuration = '24h';
    bool boosting = false;

    const tiers = [
      (duration: '24h', cost: 15, mult: '2.2×'),
      (duration: '48h', cost: 30, mult: '2.6×'),
      (duration: '72h', cost: 50, mult: '3.0×'),
    ];

    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => Container(
          padding: EdgeInsets.fromLTRB(
            20,
            14,
            20,
            MediaQuery.of(ctx).padding.bottom + 20,
          ),
          decoration: BoxDecoration(
            color: tDark.surfaceCard,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(FolioMetrics.outerRadius),
            ),
            border: Border.all(color: tDark.borderSubtle),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 38,
                height: 4,
                decoration: BoxDecoration(
                  color: tDark.borderSubtle,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.rocket_launch_rounded,
                    color: Color(0xFFF59E0B),
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    "Boost Cody's",
                    style: FolioTypography.display(
                      color: tDark.inkPrimary,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: tiers.map((tier) {
                  final picked = selectedDuration == tier.duration;
                  return Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: GestureDetector(
                        onTap: () {
                          HapticFeedback.selectionClick();
                          setModalState(() => selectedDuration = tier.duration);
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 160),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: picked
                                ? const Color(0xFFF59E0B)
                                    .withValues(alpha: 0.18)
                                : tDark.surfaceElevated,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: picked
                                  ? const Color(0xFFF59E0B)
                                  : tDark.borderSubtle,
                              width: picked ? 1.5 : 1,
                            ),
                          ),
                          child: Column(
                            children: [
                              Text(
                                tier.duration,
                                style: FolioTypography.display(
                                  color: picked
                                      ? const Color(0xFFF59E0B)
                                      : tDark.inkPrimary,
                                  fontSize: 15,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '${tier.cost} ${l10n.coin}',
                                style: FolioTypography.mono(
                                  color: tDark.inkSecondary,
                                  fontSize: 10.5,
                                ),
                              ),
                              Text(
                                '${tier.mult} reach',
                                style: FolioTypography.mono(
                                  color: tDark.inkMuted,
                                  fontSize: 9,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FolioTactileButton(
                  label: "Boost ($selectedDuration)",
                  leadingIcon: Icons.rocket_launch_rounded,
                  variant: FolioButtonVariant.primaryCoral,
                  phase: boosting
                      ? FolioButtonPhase.loading
                      : FolioButtonPhase.idle,
                  onPressed: boosting
                      ? null
                      : () async {
                          setModalState(() => boosting = true);
                          try {
                            final res = await FirebaseFunctions.instanceFor(
                              region: 'us-central1',
                            ).httpsCallable('purchaseGrowthItem').call({
                              'itemType': 'teaser_boost',
                              'itemId': teaser.id,
                              'duration': selectedDuration,
                            });
                            final d = (res.data as Map?) ?? {};
                            if (!mounted) return;
                            if (d['success'] == true) {
                              setState(() => _boostedIds.add(teaser.id));
                              if (ctx.mounted) Navigator.pop(ctx);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    "Cody's Boost ($selectedDuration) 🚀",
                                  ),
                                  backgroundColor: tDark.statusSuccess,
                                ),
                              );
                            } else {
                              setModalState(() => boosting = false);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(l10n.insufficientCoins),
                                  backgroundColor: tDark.statusWarning,
                                ),
                              );
                            }
                          } catch (e) {
                            if (ctx.mounted) {
                              setModalState(() => boosting = false);
                            }
                            if (mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(l10n.error(e.toString())),
                                  backgroundColor: tDark.statusDanger,
                                ),
                              );
                            }
                          }
                        },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Report Teaser Dialog (writes directly to `reports` with `targetType: 'teaser'`
  /// matching `firestore.rules` & `admin_rbac_support.js` for both story-linked & independent teasers).
  Future<void> _openReportTeaserDialog(StoryTeaser teaser) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      await LoginDialog.show(context);
      return;
    }
    final l10n = AppLocalizations.of(context)!;
    const tDark = FolioTokens.dark;
    final reasonCtrl = TextEditingController();
    bool submitting = false;
    final presets = [
      l10n.reportReasonSpam,
      l10n.reportReasonHarassment,
      l10n.reportReasonInappropriateProfile,
      l10n.reportReasonImpersonation,
    ];

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          backgroundColor: tDark.surfaceCard,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
            side: BorderSide(color: tDark.borderSubtle),
          ),
          title: Text(
            l10n.reportPost,
            style: FolioTypography.display(
              color: tDark.inkPrimary,
              fontSize: 18,
            ),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: presets.map((preset) {
                    final selected = reasonCtrl.text.trim() == preset;
                    return GestureDetector(
                      onTap: () {
                        setDialogState(() => reasonCtrl.text = preset);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: selected
                              ? tDark.signalCoral.withValues(alpha: 0.2)
                              : tDark.surfaceElevated,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: selected
                                ? tDark.signalCoral
                                : tDark.borderSubtle,
                          ),
                        ),
                        child: Text(
                          preset,
                          style: FolioTypography.body(
                            color: selected
                                ? tDark.signalCoral
                                : tDark.inkSecondary,
                            fontSize: 11.5,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: reasonCtrl,
                  minLines: 2,
                  maxLines: 4,
                  maxLength: 500,
                  onChanged: (_) => setDialogState(() {}),
                  style: FolioTypography.body(color: tDark.inkPrimary),
                  decoration: InputDecoration(
                    hintText: l10n.reportReason,
                    hintStyle: FolioTypography.body(color: tDark.inkMuted),
                    filled: true,
                    fillColor: tDark.surfaceElevated,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: tDark.borderSubtle),
                    ),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: submitting ? null : () => Navigator.pop(ctx),
              child: Text(
                l10n.cancel,
                style: FolioTypography.body(color: tDark.inkSecondary),
              ),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: tDark.signalCoral,
                foregroundColor: Colors.white,
              ),
              onPressed: submitting || reasonCtrl.text.trim().isEmpty
                  ? null
                  : () async {
                      setDialogState(() => submitting = true);
                      try {
                        await FirebaseFirestore.instance
                            .collection('reports')
                            .add({
                          'userId': user.uid,
                          'reporterId': user.uid,
                          'reportedUserId': teaser.authorId,
                          'targetType': 'teaser',
                          'targetId': teaser.id,
                          'storyId': teaser.storyId ?? '',
                          'targetName':
                              (teaser.storyTitle ?? teaser.authorName ?? '')
                                  .toString()
                                  .trim(),
                          'reason': reasonCtrl.text.trim(),
                          'type': 'teaser_report',
                          'status': 'pending',
                          'timestamp': FieldValue.serverTimestamp(),
                          'createdAt': FieldValue.serverTimestamp(),
                        });
                        if (ctx.mounted) Navigator.pop(ctx);
                        if (mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(l10n.reportSent),
                              backgroundColor: tDark.statusSuccess,
                            ),
                          );
                        }
                      } catch (_) {
                        if (ctx.mounted) {
                          setDialogState(() => submitting = false);
                        }
                        if (mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(l10n.unknownError)),
                          );
                        }
                      }
                    },
              child: submitting
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : Text(l10n.send),
            ),
          ],
        ),
      ),
    );
    reasonCtrl.dispose();
  }

  void _showShareOptions(StoryTeaser teaser) {
    final l10n = AppLocalizations.of(context)!;
    const tDark = FolioTokens.dark;
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        margin: const EdgeInsets.fromLTRB(12, 0, 12, 12),
        padding: EdgeInsets.only(
          left: 18,
          right: 18,
          top: 12,
          bottom: MediaQuery.of(ctx).padding.bottom + 18,
        ),
        decoration: BoxDecoration(
          color: tDark.surfaceCard,
          borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
          border: Border.all(
            color: tDark.borderSubtle,
            width: FolioMetrics.hairline,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 34,
              height: 4,
              decoration: BoxDecoration(
                color: tDark.borderSubtle,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              l10n.share,
              style: FolioTypography.display(
                color: tDark.inkPrimary,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: FolioTactileButton(
                    label: l10n.sendMessage,
                    leadingIcon: Icons.people_alt_rounded,
                    variant: FolioButtonVariant.petrolSecondary,
                    expanded: true,
                    onPressed: () {
                      Navigator.pop(ctx);
                      showModalBottomSheet<void>(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        builder: (_) => FriendSelectionSheet(teaser: teaser),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: FolioTactileButton(
                    label: l10n.share,
                    leadingIcon: Icons.share_rounded,
                    expanded: true,
                    onPressed: () {
                      Navigator.pop(ctx);
                      final shareText = l10n.codyShareText(
                        teaser.teaserText.replaceAll('*', ''),
                      );
                      SharePlus.instance.share(ShareParams(text: shareText));
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Color _hexToColor(String hexString) {
    if (hexString.isEmpty) return const Color(0xFF0E1017);
    try {
      final buffer = StringBuffer();
      if (hexString.length == 6 || hexString.length == 7) buffer.write('ff');
      buffer.write(hexString.replaceFirst('#', ''));
      return Color(int.parse(buffer.toString(), radix: 16));
    } catch (_) {
      return const Color(0xFF0E1017);
    }
  }

  String _formatCount(int count) {
    if (count >= 1000000) {
      final v = count / 1000000;
      return '${v.toStringAsFixed(v.truncateToDouble() == v ? 0 : 1)}M';
    } else if (count >= 1000) {
      final v = count / 1000;
      return '${v.toStringAsFixed(v.truncateToDouble() == v ? 0 : 1)}K';
    }
    return count.toString();
  }

  List<InlineSpan> _buildQuoteSpans(String text, TextStyle base) {
    final regex = RegExp(r'\*([^*]+)\*');
    final spans = <InlineSpan>[];
    var cursor = 0;
    for (final m in regex.allMatches(text)) {
      if (m.start > cursor) {
        spans.add(TextSpan(text: text.substring(cursor, m.start)));
      }
      spans.add(
        TextSpan(
          text: m.group(1) ?? '',
          style: base.copyWith(
            color: const Color(0xFFF97316),
            fontWeight: FontWeight.w800,
          ),
        ),
      );
      cursor = m.end;
    }
    if (cursor < text.length) {
      spans.add(TextSpan(text: text.substring(cursor)));
    }
    return spans;
  }

  Widget _buildReelCard(StoryTeaser teaser) {
    final l10n = AppLocalizations.of(context)!;
    const tDark = FolioTokens.dark;
    final currentUid = FirebaseAuth.instance.currentUser?.uid;
    final isOwner = currentUid != null && currentUid == teaser.authorId;
    final isLiked = _likedIds.contains(teaser.id);
    final isSaved = _savedIds.contains(teaser.id);
    final isFollowing = _followingIds.contains(teaser.authorId);
    final isBoosted = _boostedIds.contains(teaser.id);
    final likesCount = _likesCountOverrides[teaser.id] ?? teaser.likesCount;
    final storyId = (teaser.storyId ?? '').trim();
    final hasStory = storyId.isNotEmpty;
    final storyMeta = hasStory ? _storyMetaCache[storyId] : null;
    final hasAudio = (teaser.backgroundAudioUrl ?? '').trim().isNotEmpty;
    final isThisAudioPlaying = _playingTeaserId == teaser.id && _audioPlaying;
    final isFanCody = teaser.storyAuthorName != null &&
        teaser.storyAuthorName!.trim().isNotEmpty &&
        teaser.authorName != null &&
        teaser.storyAuthorName!.trim().toLowerCase() !=
            teaser.authorName!.trim().toLowerCase();

    final colors = teaser.gradientColors.map(_hexToColor).toList();
    if (colors.isEmpty) {
      colors.addAll(const [Color(0xFF0E1017), Color(0xFF1F2433)]);
    }
    if (colors.length == 1) colors.add(colors.first);

    final quoteStyle = GoogleFonts.playfairDisplay(
      color: tDark.inkPrimary,
      fontSize: 22,
      height: 1.5,
      fontWeight: FontWeight.w600,
      fontStyle: FontStyle.italic,
    );

    final genres = <String>[];
    if (storyMeta?.category != null && storyMeta!.category!.isNotEmpty) {
      genres.add(
        CategoryHelper.getTranslatedCategory(context, storyMeta.category!),
      );
    } else if (hasStory) {
      genres.add(l10n.story);
    } else {
      genres.add(l10n.independentPost);
    }

    return GestureDetector(
      onDoubleTap: () => _onDoubleTap(teaser),
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (CodexCachedImage.isValidUrl(teaser.backgroundImageUrl))
            CodexCachedImage(
              imageUrl: teaser.backgroundImageUrl!,
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
              memCacheWidth: 540,
              memCacheHeight: 960,
              placeholder: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: colors,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
              ),
              errorWidget: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: colors,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
              ),
            )
          else
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: colors,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),

          // Nocturnal Literary Vignette Scrim
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    tDark.bgCanvas.withValues(alpha: 0.7),
                    tDark.bgCanvas.withValues(alpha: 0.44),
                    tDark.bgCanvas.withValues(alpha: 0.94),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: const [0.0, 0.45, 1.0],
                ),
              ),
            ),
          ),

          // Center Editorial Quote Stage
          Center(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(26, 86, 78, 196),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (isBoosted || isFanCody) ...[
                    Wrap(
                      spacing: 6,
                      alignment: WrapAlignment.center,
                      children: [
                        if (isBoosted)
                          FolioMonoBadge(
                            icon: Icons.rocket_launch_rounded,
                            label: 'BOOSTED',
                            backgroundColor:
                                const Color(0xFFF59E0B).withValues(alpha: 0.2),
                            textColor: const Color(0xFFF59E0B),
                            borderColor:
                                const Color(0xFFF59E0B).withValues(alpha: 0.45),
                            fontSize: 9,
                          ),
                        if (isFanCody)
                          FolioMonoBadge(
                            icon: Icons.auto_stories_rounded,
                            label: 'FAN-CODY',
                            backgroundColor:
                                tDark.petrolTeal.withValues(alpha: 0.22),
                            textColor: tDark.petrolTeal,
                            borderColor:
                                tDark.petrolTeal.withValues(alpha: 0.45),
                            fontSize: 9,
                          ),
                      ],
                    ),
                    const SizedBox(height: 12),
                  ],
                  Container(
                    width: 28,
                    height: 3,
                    color: tDark.signalCoral,
                  ),
                  const SizedBox(height: 16),
                  Text.rich(
                    TextSpan(
                      style: quoteStyle,
                      children: [
                        const TextSpan(text: '“'),
                        ..._buildQuoteSpans(teaser.teaserText, quoteStyle),
                        const TextSpan(text: '”'),
                      ],
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 8,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 16),
                  Container(
                    width: 28,
                    height: 3,
                    color: tDark.signalCoral,
                  ),
                  if (hasAudio) ...[
                    const SizedBox(height: 16),
                    GestureDetector(
                      onTap: () => _toggleAudio(teaser),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: tDark.surfaceCard.withValues(alpha: 0.85),
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(
                            color: isThisAudioPlaying
                                ? tDark.signalCoral
                                : tDark.borderSubtle,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              isThisAudioPlaying
                                  ? Icons.pause_circle_filled_rounded
                                  : Icons.play_circle_fill_rounded,
                              color: tDark.signalCoral,
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              l10n.audioUpper,
                              style: FolioTypography.mono(
                                color: tDark.inkPrimary,
                                fontSize: 10.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),

          if (_heartAnimatingTeaserId == teaser.id)
            Center(
              child: Icon(
                Icons.favorite_rounded,
                color: tDark.signalCoral,
                size: 84,
              ),
            ),

          // Right Side Tactile Action Rail (Avatar, Like, Comment, Save, Tip/Boost, Report, Share)
          Positioned(
            right: 12,
            bottom: 168 + MediaQuery.of(context).padding.bottom,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                _buildProfileAvatar(teaser, isOwner, isFollowing),
                const SizedBox(height: 14),
                _buildRailActionButton(
                  icon: isLiked
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                  iconColor: isLiked ? tDark.signalCoral : tDark.inkPrimary,
                  label: _formatCount(likesCount),
                  onTap: () {
                    HapticFeedback.lightImpact();
                    _toggleLike(teaser);
                  },
                ),
                const SizedBox(height: 10),
                _buildRailActionButton(
                  icon: Icons.chat_bubble_outline_rounded,
                  label: l10n.comments,
                  onTap: () {
                    HapticFeedback.selectionClick();
                    showModalBottomSheet<void>(
                      context: context,
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,
                      builder: (_) => TeaserCommentsSheet(teaserId: teaser.id),
                    );
                  },
                ),
                const SizedBox(height: 10),
                _buildRailActionButton(
                  icon: isSaved
                      ? Icons.bookmark_rounded
                      : Icons.bookmark_border_rounded,
                  iconColor: isSaved ? tDark.signalCoral : tDark.inkPrimary,
                  label: l10n.saved,
                  onTap: () {
                    HapticFeedback.lightImpact();
                    _toggleSave(teaser);
                  },
                ),
                const SizedBox(height: 10),
                if (isOwner)
                  _buildRailActionButton(
                    icon: Icons.rocket_launch_rounded,
                    iconColor: const Color(0xFFF59E0B),
                    label: 'Boost',
                    onTap: () {
                      HapticFeedback.lightImpact();
                      _openBoostSheet(teaser);
                    },
                  )
                else ...[
                  _buildRailActionButton(
                    icon: Icons.bolt_rounded,
                    iconColor: const Color(0xFFF97316),
                    label: l10n.storyTip,
                    onTap: () {
                      HapticFeedback.lightImpact();
                      _openTipSheet(teaser);
                    },
                  ),
                  const SizedBox(height: 10),
                  _buildRailActionButton(
                    icon: Icons.flag_outlined,
                    iconColor: tDark.inkSecondary,
                    label: l10n.report,
                    onTap: () {
                      HapticFeedback.selectionClick();
                      _openReportTeaserDialog(teaser);
                    },
                  ),
                ],
                const SizedBox(height: 10),
                _buildRailActionButton(
                  icon: Icons.send_rounded,
                  label: l10n.send,
                  onTap: () => _showShareOptions(teaser),
                ),
              ],
            ),
          ),

          // Bottom Nocturnal Info Bento Card
          Positioned(
            left: 14,
            right: 72,
            bottom: 14 + MediaQuery.of(context).padding.bottom,
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: tDark.surfaceCard.withValues(alpha: 0.92),
                borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
                border: Border.all(
                  color: tDark.borderSubtle,
                  width: FolioMetrics.hairline,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      ...genres.map(
                        (genre) => Padding(
                          padding: const EdgeInsets.only(right: 6),
                          child: FolioMonoBadge(
                            label: folioUpper(context, genre),
                            backgroundColor:
                                tDark.signalCoral.withValues(alpha: 0.16),
                            textColor: tDark.signalCoral,
                            borderColor:
                                tDark.signalCoral.withValues(alpha: 0.35),
                            fontSize: 9,
                          ),
                        ),
                      ),
                      const Spacer(),
                      FolioMonoBadge(
                        icon: Icons.visibility_outlined,
                        label: _formatCount(teaser.viewsCount),
                        backgroundColor: tDark.surfaceElevated,
                        textColor: tDark.inkSecondary,
                        borderColor: tDark.borderSubtle,
                        fontSize: 9.5,
                      ),
                      if (storyMeta?.readingMinutes != null &&
                          storyMeta!.readingMinutes! > 0) ...[
                        const SizedBox(width: 6),
                        FolioMonoBadge(
                          icon: Icons.schedule_rounded,
                          label:
                              '${storyMeta.readingMinutes} ${l10n.readingTime}',
                          backgroundColor: tDark.surfaceElevated,
                          textColor: tDark.inkSecondary,
                          borderColor: tDark.borderSubtle,
                          fontSize: 9.5,
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 10),
                  if (teaser.storyTitle != null &&
                      teaser.storyTitle!.trim().isNotEmpty) ...[
                    Text(
                      teaser.storyTitle!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: FolioTypography.display(
                        color: tDark.inkPrimary,
                        fontSize: 18,
                        letterSpacing: -0.4,
                      ),
                    ),
                    const SizedBox(height: 3),
                  ],
                  if (teaser.description != null &&
                      teaser.description!.isNotEmpty) ...[
                    Text(
                      teaser.description!,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: FolioTypography.body(
                        color: tDark.inkSecondary,
                        fontSize: 13,
                        height: 1.3,
                      ),
                    ),
                    const SizedBox(height: 10),
                  ],
                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => PublicProfileScreen(
                                  userId: teaser.authorId,
                                ),
                              ),
                            );
                          },
                          child: Row(
                            children: [
                              CodexAvatar(
                                imageUrl: teaser.authorPic,
                                name: teaser.storyAuthorName ??
                                    teaser.authorName ??
                                    l10n.unknown,
                                radius: 15,
                                showBorder: true,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      teaser.storyAuthorName ??
                                          teaser.authorName ??
                                          l10n.unknown,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: FolioTypography.display(
                                        color: tDark.inkPrimary,
                                        fontSize: 13,
                                        letterSpacing: -0.2,
                                      ),
                                    ),
                                    Text(
                                      '@${(teaser.authorName ?? 'codex').replaceAll(' ', '').toLowerCase()}',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: FolioTypography.mono(
                                        color: tDark.inkMuted,
                                        fontSize: 9.5,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      if (currentUid != null && !isOwner)
                        GestureDetector(
                          onTap: () {
                            HapticFeedback.selectionClick();
                            _toggleFollow(teaser);
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: isFollowing
                                  ? Colors.transparent
                                  : tDark.signalCoral,
                              borderRadius: BorderRadius.circular(
                                FolioMetrics.innerRadius + 2,
                              ),
                              border: Border.all(
                                color: isFollowing
                                    ? tDark.borderSubtle
                                    : tDark.signalCoral,
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  isFollowing
                                      ? Icons.check_rounded
                                      : Icons.add_rounded,
                                  color: Colors.white,
                                  size: 12,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  isFollowing ? l10n.following : l10n.follow,
                                  style: FolioTypography.mono(
                                    color: Colors.white,
                                    fontSize: 9.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
                  if (hasStory) ...[
                    const SizedBox(height: 12),
                    FolioTactileButton(
                      label: l10n.readNow,
                      leadingIcon: Icons.menu_book_rounded,
                      trailingArrow: true,
                      expanded: true,
                      height: 42,
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => StoryDetailScreen(
                              storyId: storyId,
                              storyTitle: teaser.storyTitle ?? l10n.untitled,
                              imageUrl: teaser.backgroundImageUrl ?? '',
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRailActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    Color iconColor = Colors.white,
  }) {
    const tDark = FolioTokens.dark;
    return Column(
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: tDark.surfaceCard.withValues(alpha: 0.9),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: tDark.borderSubtle,
                width: FolioMetrics.hairline,
              ),
            ),
            child: Icon(icon, color: iconColor, size: 20),
          ),
        ),
        const SizedBox(height: 3),
        Text(
          label,
          style: FolioTypography.mono(
            color: tDark.inkPrimary,
            fontSize: 9,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  Widget _buildProfileAvatar(
    StoryTeaser teaser,
    bool isOwner,
    bool isFollowing,
  ) {
    const tDark = FolioTokens.dark;
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => PublicProfileScreen(userId: teaser.authorId),
          ),
        );
      },
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          CodexAvatar(
            imageUrl: teaser.authorPic,
            name: teaser.authorName ?? 'Codex',
            radius: 21,
            showBorder: true,
          ),
          if (!isOwner)
            Positioned(
              bottom: -5,
              left: 0,
              right: 0,
              child: GestureDetector(
                onTap: () => _toggleFollow(teaser),
                child: Center(
                  child: Container(
                    height: 18,
                    width: 18,
                    decoration: BoxDecoration(
                      color: isFollowing
                          ? tDark.statusSuccess
                          : tDark.signalCoral,
                      borderRadius: BorderRadius.circular(5),
                      border: Border.all(color: tDark.bgCanvas, width: 1.5),
                    ),
                    child: Icon(
                      isFollowing ? Icons.check : Icons.add,
                      color: Colors.white,
                      size: 11,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const tDark = FolioTokens.dark;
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
      ),
      body: PageView.builder(
        controller: _pageController,
        scrollDirection: Axis.vertical,
        itemCount: _teasers.length + (_hasMoreGlobal ? 1 : 0),
        onPageChanged: (index) {
          _recordCurrentPageDwell();
          _flushPendingViews();
          _currentIndex = index;
          _pageEnteredAt = DateTime.now();
          if (_audioPlaying) {
            _audioPlayer.stop();
            setState(() {
              _audioPlaying = false;
              _playingTeaserId = null;
            });
          }
          if (index >= _teasers.length - 2) {
            _fetchGlobalTeasers();
          }
        },
        itemBuilder: (context, index) {
          if (index == _teasers.length) {
            return Center(
              child: CircularProgressIndicator(color: tDark.signalCoral),
            );
          }
          return _buildReelCard(_teasers[index]);
        },
      ),
    );
  }
}
