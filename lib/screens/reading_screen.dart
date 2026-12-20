import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:appflowy_editor/appflowy_editor.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:flutter/foundation.dart' show kIsWeb, defaultTargetPlatform;
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:codex_app/services/voice_note_service.dart';

import 'coin_store_screen.dart';
import 'create_teaser_screen.dart';
import 'quote_studio_screen.dart';
import '../services/notification_service.dart';
import '../services/smart_retention_notification_service.dart';
import '../services/ad_helper.dart';
import '../services/app_config_service.dart';
import '../main.dart' show adSdkReady;
import '../services/tts_service.dart';
import '../services/xp_service.dart';
import '../widgets/banner_ad_widget.dart';
import '../widgets/story/tip_dialog.dart';
import '../services/reading_activity_service.dart';
import '../services/reading_habit_service.dart';
import '../services/age_eligibility_service.dart';
import '../services/home_widget_service.dart';

import '../widgets/reading/chapter_locked_view.dart';
import '../widgets/auth/login_dialog.dart';
import '../widgets/reading/appearance_settings_sheet.dart';
import '../widgets/reading/comments_bottom_sheet.dart';
import '../widgets/reading/paragraph_with_comments.dart';
import '../utils/co_author_helper.dart';
import '../utils/micro_interaction_helper.dart';
import '../widgets/discussion/create_post_sheet.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/skeleton/skeleton_loaders.dart';
import '../providers/premium_provider.dart';
import '../providers/story_provider.dart';

import '../services/reader_analytics_service.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/reading/story_choice_poll_widget.dart';
import '../widgets/common/report_content_dialog.dart';
import '../widgets/reading/smart_auto_scroll_controller.dart';

enum ReadingTheme {
  light,
  dark,
  sepia,
  paper,
  sakura,
  lavender,
  mint,
  peach,
  berry
}

class ReadingScreen extends ConsumerStatefulWidget {
  final String storyTitle;
  final String chapterTitle;
  final dynamic chapterContent;
  final String storyId;
  final String chapterId;
  final String imageUrl;
  final String authorId;
  final String authorName;
  final int chapterIndex;
  final String? initialAction;
  final String? authorNoteAudioUrl;
  final List<DocumentSnapshot>?
      preloadedChapters; // OPTIMIZATION: reuse chapter list
  final bool isAdminModerationPreview;

  const ReadingScreen({
    super.key,
    required this.storyTitle,
    this.chapterTitle = "Chapter",
    this.chapterContent = "Content not loaded.",
    required this.storyId,
    required this.chapterId,
    required this.imageUrl,
    required this.authorId,
    required this.authorName,
    required this.chapterIndex,
    this.initialAction,
    this.authorNoteAudioUrl,
    this.preloadedChapters,
    this.isAdminModerationPreview = false,
  });

  @override
  ConsumerState<ReadingScreen> createState() => _ReadingScreenState();
}

class _ReadingScreenState extends ConsumerState<ReadingScreen>
    with TickerProviderStateMixin {
  bool _isInitialized = false;
  bool _isMatureContentBlocked = false;
  // Görünüm Ayarları
  double _fontSize = 20.0;
  ReadingTheme _activeTheme = ReadingTheme.paper;
  Color _bgColor = const Color(0xFFF8F5F2);
  Color _textColor = const Color(0xFF2C2C2C);
  double _warmthLevel = 0.0;
  String _fontFamily = 'Merriweather';
  final List<String> _fontOptions = [
    'Playfair Display',
    'Cormorant Garamond',
    'Lora',
    'Merriweather',
    'Outfit',
    'Montserrat',
  ];

  // Durum Yönetimi
  bool _isLoading = true;
  bool _isLocked = false;
  bool _isLiked = false;
  int _chapterPrice = 5;
  String? _readerGender;
  String? _readerAgeGroup;
  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";

  // Focus Mode / Pomodoro Timer State
  Timer? _focusTimer;
  int _focusRemainingSeconds = 0;
  int _focusInitialSeconds = 0;
  bool _isTimerActive = false;
  bool _isTimerPaused = false;
  Offset? _lastTapPosition;

  // AppFlowy & Scrolling
  EditorState? _editorState;
  final ScrollController _scrollController = ScrollController();
  final FocusNode _focusNode = FocusNode();

  // TTS & Veri
  final TtsService _ttsService = TtsService();
  final VoiceNoteService _authorVoiceNoteService = VoiceNoteService();
  List<DocumentSnapshot> _allChapters = [];
  DateTime? _startTime;

  // Live word-by-word TTS highlight state & sequential paragraph queue
  final ValueNotifier<TtsHighlightState?> _ttsHighlightNotifier =
      ValueNotifier<TtsHighlightState?>(null);
  final Map<int, GlobalKey> _paragraphKeys = {};
  int _activeTtsParagraphIndex = -1;
  bool _showTtsOverlay = false;
  bool _ttsLanguageResolvedFromStory = false;

  // Reklamlar
  InterstitialAd? _interstitialAd;
  VoidCallback? _cancelAdSdkListener;
  ProviderSubscription<PremiumState>? _premiumSubscription;
  DocumentSnapshot? _nextChapterDocToNavigate;
  int? _nextChapterIndexToNavigate;
  String? _authorVoiceNoteUrl;

  // Wattpad tarzı inline yorumlar
  Map<int, int> _paragraphCommentCounts = {};
  String? _selectedQuote;
  final ValueNotifier<({String text, int paragraphIndex})?> _selectionNotifier =
      ValueNotifier<({String text, int paragraphIndex})?>(null);
  String _selectedTtsLanguage = "tr-TR";
  String? _cachedFullText;
  final ValueNotifier<double> _scrollProgressNotifier = ValueNotifier(0.0);
  double _maxScrollProgress = 0.0;

  int _localLikesCount = 0;
  int _localCommentsCount = 0;

  // Hands-Free Auto Scroll
  SmartAutoScrollController? _autoScrollController;
  bool _showAutoScrollOverlay = false;

  // Learned reading habit metadata for this story
  List<dynamic> _storyCategories = const [];
  List<dynamic> _storyTags = const [];
  String? _storyFormat;
  bool _isStoryCompleted = false;
  bool _storyHasAudio = false;
  int? _storyTotalWords;
  bool _habitExitRecorded = false;

  // Co-author color attribution
  List<CoAuthorEntry> _coAuthorRoster = const [];
  List<String> _paragraphAuthors = const [];
  String _chapterAuthorId = '';
  bool _showCoAuthorColors = true;

  void _recordHabitSignal(String eventType) {
    if (widget.storyId.isEmpty || widget.storyId.startsWith('static_')) return;
    unawaited(
      ReadingHabitService.instance.recordStorySignal(
        storyId: widget.storyId,
        authorId: widget.authorId,
        categories: _storyCategories,
        tags: _storyTags,
        storyFormat: _storyFormat,
        isCompletedStory: _isStoryCompleted,
        hasAudio: _storyHasAudio,
        wordCount: _storyTotalWords,
        eventType: eventType,
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    _authorVoiceNoteUrl = widget.authorNoteAudioUrl;
    _startTime = DateTime.now();
    _initTts();
    _checkAccessAndInit();
    _fetchAllChapters();
    _loadCommentCounts();
    _scrollController.addListener(_onScroll);
    if (!kIsWeb) {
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
      SmartRetentionNotificationService.recordLastReadStory(
        storyId: widget.storyId,
        title: widget.storyTitle,
      );
    }
    ReadingActivityService.instance.startReadingSession(
      storyId: widget.storyId,
      chapterId: widget.chapterId,
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_isInitialized) {
      _isInitialized = true;
      _initializeReaderWithAgeCheck();
    }
  }

  Future<void> _initializeReaderWithAgeCheck() async {
    if (!widget.isAdminModerationPreview) {
      try {
        final storyDoc = await FirebaseFirestore.instance
            .collection('stories')
            .doc(widget.storyId)
            .get()
            .timeout(const Duration(seconds: 4));
        final storyData = storyDoc.data() ?? {};
        if (AgeEligibilityService.isMatureStory(storyData) &&
            !(await AgeEligibilityService.canAccessMatureContent(
              currentUserId,
            ))) {
          if (mounted) setState(() => _isMatureContentBlocked = true);
          return;
        }
      } catch (e) {
        debugPrint('Mature-content age check unavailable: $e');
      }
    }
    await _initAppFlowyController();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final max = _scrollController.position.maxScrollExtent;
    if (max <= 0) return;
    final progress = (_scrollController.offset / max).clamp(0.0, 1.0);
    if ((progress - _scrollProgressNotifier.value).abs() < 0.001) return;
    _scrollProgressNotifier.value = progress;
    if (progress > _maxScrollProgress) {
      _maxScrollProgress = progress;
    }
  }

  // BILLING-SAFE: Shares ONE capped query with the unified comments sheet (zero double reads!)
  void _loadCommentCounts() async {
    try {
      final feed = await ChapterCommentsCache.fetchInitial(
        widget.storyId,
        widget.chapterId,
      );
      final counts = ChapterCommentsCache.computeParagraphCounts(feed.items);
      if (mounted) {
        setState(() {
          _paragraphCommentCounts = counts;
          if (_localCommentsCount < feed.items.length) {
            _localCommentsCount = feed.items.length;
          }
        });
      }
    } catch (e) {
      debugPrint('Comment counts error: $e');
    }
  }

  @override
  void dispose() {
    ReadingActivityService.instance.stopReadingSession();
    _autoScrollController?.dispose();
    ReaderAnalyticsService.instance.flushSessionMetrics(
      storyId: widget.storyId,
      chapterId: widget.chapterId,
      reachedEnd: _maxScrollProgress > 0.85,
      totalParagraphs: _editorState?.document.root.children.length ?? 0,
    );
    if (!_habitExitRecorded && _startTime != null) {
      _habitExitRecorded = true;
      final elapsedSec = DateTime.now().difference(_startTime!).inSeconds;
      if (_maxScrollProgress > 0.85) {
        _recordHabitSignal('complete');
      } else if (elapsedSec >= 45 && _maxScrollProgress >= 0.25) {
        _recordHabitSignal('deep_read');
      } else if (elapsedSec < 18 && _maxScrollProgress < 0.15) {
        _recordHabitSignal('bounce');
      }
    }
    _focusTimer?.cancel();
    _updateBadgeStats();
    _ttsService.dispose();
    _authorVoiceNoteService.dispose();
    _ttsHighlightNotifier.dispose();
    _selectionNotifier.dispose();
    _editorState?.dispose();
    _editorState = null;
    _scrollProgressNotifier.dispose();
    _scrollController.dispose();
    _focusNode.dispose();
    _premiumSubscription?.close();
    _premiumSubscription = null;
    _cancelAdSdkListener?.call();
    _cancelAdSdkListener = null;
    _interstitialAd?.dispose();
    super.dispose();
  }

  // --- Pomodoro Timer / Focus Mode Logic ---

  void _startFocusTimer(int durationSeconds) {
    if (_focusTimer != null) {
      _focusTimer!.cancel();
    }

    setState(() {
      _focusRemainingSeconds = durationSeconds;
      _focusInitialSeconds = durationSeconds;
      _isTimerActive = true;
      _isTimerPaused = false;
    });

    _focusTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {
          if (_focusRemainingSeconds > 0) {
            _focusRemainingSeconds--;
          } else {
            _focusTimer?.cancel();
            _onFocusTimerComplete();
          }
        });
      }
    });
  }

  void _pauseFocusTimer() {
    _focusTimer?.cancel();
    setState(() {
      _isTimerPaused = true;
    });
  }

  void _resumeFocusTimer() {
    _startFocusTimer(_focusRemainingSeconds);
  }

  void _stopFocusTimer() {
    _focusTimer?.cancel();
    setState(() {
      _isTimerActive = false;
      _isTimerPaused = false;
      _focusRemainingSeconds = 0;
      _focusInitialSeconds = 0;
    });
  }

  void _onFocusTimerComplete() {
    _stopFocusTimer();

    // Award XP
    XpService().awardXp(XpAction.focusReading);

    // Haptic feedback
    MicroInteractionHelper.triggerHaptic();

    // Show congratulations
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (context) {
        final t = context.folio;
        return AlertDialog(
          backgroundColor: t.surfaceCard,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(color: t.borderSubtle),
          ),
          title: Row(
            children: [
              Icon(Icons.stars_rounded, color: t.signalCoral, size: 26),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l10n.focusModeCongrats,
                  style: FolioTypography.display(
                    fontSize: 17,
                    color: t.inkPrimary,
                  ),
                ),
              ),
            ],
          ),
          content: Text(
            l10n.focusModeComplete,
            style: FolioTypography.body(fontSize: 14.5, color: t.inkSecondary),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                l10n.focusModeClose,
                style: FolioTypography.body(
                  color: t.signalCoral,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  String _formatFocusTime(int totalSeconds) {
    int minutes = totalSeconds ~/ 60;
    int seconds = totalSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  void _showFocusTimerDialog() {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            final t = context.folio;
            return AlertDialog(
              backgroundColor: t.surfaceCard,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: BorderSide(color: t.borderSubtle),
              ),
              title: Center(
                child: Text(
                  l10n.focusModeTitle,
                  style: FolioTypography.display(
                    fontSize: 18,
                    color: t.inkPrimary,
                  ),
                ),
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (!_isTimerActive) ...[
                    Text(
                      l10n.focusModeDescription,
                      style: FolioTypography.body(
                        fontSize: 13.5,
                        color: t.inkSecondary,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 22),
                    Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        _focusDurationButton(15, setDialogState),
                        _focusDurationButton(25, setDialogState),
                        _focusDurationButton(45, setDialogState),
                      ],
                    ),
                  ] else ...[
                    // Circular progress countdown
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox(
                          width: 130,
                          height: 130,
                          child: CircularProgressIndicator(
                            value: _focusInitialSeconds > 0
                                ? _focusRemainingSeconds / _focusInitialSeconds
                                : 0,
                            strokeWidth: 7,
                            backgroundColor: t.surfaceElevated,
                            valueColor:
                                AlwaysStoppedAnimation<Color>(t.signalCoral),
                          ),
                        ),
                        Text(
                          _formatFocusTime(_focusRemainingSeconds),
                          style: FolioTypography.mono(
                            fontSize: 28,
                            fontWeight: FontWeight.w700,
                            color: t.inkPrimary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        ElevatedButton.icon(
                          onPressed: () {
                            setState(() {
                              if (_isTimerPaused) {
                                _resumeFocusTimer();
                              } else {
                                _pauseFocusTimer();
                              }
                            });
                            setDialogState(() {});
                          },
                          icon: Icon(_isTimerPaused
                              ? Icons.play_arrow_rounded
                              : Icons.pause_rounded),
                          label: Text(_isTimerPaused
                              ? l10n.focusModeResume
                              : l10n.focusModePause),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: t.signalCoral,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                        OutlinedButton.icon(
                          onPressed: () {
                            setState(() {
                              _stopFocusTimer();
                            });
                            Navigator.pop(ctx);
                          },
                          icon: Icon(Icons.stop_rounded, color: t.statusDanger),
                          label: Text(
                            l10n.focusModeStop,
                            style: TextStyle(color: t.statusDanger),
                          ),
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(color: t.statusDanger),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
              actions: [
                if (!_isTimerActive)
                  TextButton(
                    onPressed: () => Navigator.pop(ctx),
                    child: Text(
                      l10n.focusModeClose,
                      style: FolioTypography.body(color: t.inkMuted),
                    ),
                  ),
              ],
            );
          },
        );
      },
    );
  }

  Widget _focusDurationButton(
      int minutes, void Function(void Function()) setDialogState) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    return ElevatedButton(
      onPressed: () {
        setState(() {
          _startFocusTimer(minutes * 60);
        });
        setDialogState(() {});
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: t.signalCoral,
        foregroundColor: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
      child: Text(
        l10n.focusModeMinutes(minutes),
        style: FolioTypography.mono(
          fontWeight: FontWeight.w700,
          fontSize: 13,
          color: Colors.white,
        ),
      ),
    );
  }

  // --- TTS Mantığı (Adaptive Native TTS + Word-by-Word Highlight) ---
  void _initTts() {
    _ttsService.initTts(
      languageCode: _selectedTtsLanguage,
      onSpeakingStateChanged: (speaking) {
        if (!mounted) return;
        final current = _ttsHighlightNotifier.value;
        if (current != null && speaking) {
          _ttsHighlightNotifier.value = TtsHighlightState(
            paragraphIndex: current.paragraphIndex,
            wordStart: current.wordStart,
            wordEnd: current.wordEnd,
            currentWord: current.currentWord,
            isPaused: false,
          );
        }
        setState(() {});
      },
      onPausedStateChanged: (paused) {
        if (!mounted) return;
        final current = _ttsHighlightNotifier.value;
        if (current != null && paused) {
          _ttsHighlightNotifier.value = TtsHighlightState(
            paragraphIndex: current.paragraphIndex,
            wordStart: current.wordStart,
            wordEnd: current.wordEnd,
            currentWord: current.currentWord,
            isPaused: true,
          );
        }
        setState(() {});
      },
      onWordProgress: (start, end, word) {
        if (!mounted || _activeTtsParagraphIndex < 0) return;
        _ttsHighlightNotifier.value = TtsHighlightState(
          paragraphIndex: _activeTtsParagraphIndex,
          wordStart: start,
          wordEnd: end,
          currentWord: word,
          isPaused: false,
        );
      },
      onUtteranceComplete: () {
        if (!mounted) return;
        _advanceTtsParagraph();
      },
    );
  }

  List<MapEntry<int, String>> _getSpeakableParagraphs() {
    final nodes = _editorState?.document.root.children.toList() ?? const [];
    final entries = <MapEntry<int, String>>[];
    for (var i = 0; i < nodes.length; i++) {
      final text = (nodes[i].delta?.toPlainText() ?? '').trimRight();
      if (text.trim().isNotEmpty) {
        entries.add(MapEntry(i, text));
      }
    }
    return entries;
  }

  Future<void> _speakParagraphEntry(MapEntry<int, String> entry) async {
    if (!mounted) return;
    setState(() {
      _activeTtsParagraphIndex = entry.key;
      _showTtsOverlay = true;
      _showAutoScrollOverlay = false;
    });
    _ttsHighlightNotifier.value = TtsHighlightState(
      paragraphIndex: entry.key,
      wordStart: 0,
      wordEnd: 0,
      currentWord: '',
      isPaused: false,
    );
    _scrollToActiveTtsParagraph(entry.key);
    await _ttsService.speak(entry.value);
  }

  void _scrollToActiveTtsParagraph(int paragraphIndex) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final ctx = _paragraphKeys[paragraphIndex]?.currentContext;
      if (ctx != null) {
        Scrollable.ensureVisible(
          ctx,
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeOutCubic,
          alignment: 0.25,
        );
      }
    });
  }

  Future<void> _startTtsReading({int? startParagraphIndex}) async {
    final paragraphs = _getSpeakableParagraphs();
    if (paragraphs.isEmpty) {
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.readingTtsNotLoaded),
          ),
        );
      }
      return;
    }

    final targetIdx = startParagraphIndex ??
        (_activeTtsParagraphIndex >= 0 ? _activeTtsParagraphIndex : null);
    final chosen = targetIdx != null
        ? paragraphs.firstWhere(
            (e) => e.key >= targetIdx,
            orElse: () => paragraphs.first,
          )
        : paragraphs.first;

    _recordHabitSignal('audio');
    await _speakParagraphEntry(chosen);
  }

  Future<void> _advanceTtsParagraph() async {
    final paragraphs = _getSpeakableParagraphs();
    final curPos =
        paragraphs.indexWhere((e) => e.key == _activeTtsParagraphIndex);
    if (curPos >= 0 && curPos + 1 < paragraphs.length) {
      await _speakParagraphEntry(paragraphs[curPos + 1]);
    } else {
      _stopTtsReading();
    }
  }

  Future<void> _previousTtsParagraph() async {
    final paragraphs = _getSpeakableParagraphs();
    final curPos =
        paragraphs.indexWhere((e) => e.key == _activeTtsParagraphIndex);
    if (curPos > 0) {
      await _speakParagraphEntry(paragraphs[curPos - 1]);
    } else if (paragraphs.isNotEmpty) {
      await _speakParagraphEntry(paragraphs.first);
    }
  }

  Future<void> _stopTtsReading() async {
    await _ttsService.stop();
    if (!mounted) return;
    _ttsHighlightNotifier.value = null;
    setState(() {
      _activeTtsParagraphIndex = -1;
      _showTtsOverlay = false;
    });
  }

  // --- Veri ve Erişim ---
  String _getFullChapterText() {
    if (_cachedFullText != null && _cachedFullText!.isNotEmpty) {
      return _cachedFullText!;
    }
    final editorState = _editorState;
    if (editorState == null) return "";
    try {
      final buffer = StringBuffer();
      final nodes = editorState.document.root.children;
      for (var node in nodes) {
        final plainText = node.delta?.toPlainText();
        if (plainText != null && plainText.isNotEmpty) {
          buffer.writeln(plainText);
        }
      }
      _cachedFullText = buffer.toString().trim();
      return _cachedFullText!;
    } catch (e) {
      debugPrint("Metin çıkarma hatası: $e");
      return "";
    }
  }

  Future<void> _initAppFlowyController() async {
    if (currentUserId.isEmpty) return;
    final l10n = AppLocalizations.of(context)!;
    dynamic content = widget.chapterContent;
    final bool needsRemoteFetch = content == null ||
        content.toString().trim().isEmpty ||
        content == "Content not loaded." ||
        content == "Loading..." ||
        content == l10n.loading;

    if (needsRemoteFetch && widget.chapterId.isNotEmpty) {
      try {
        final chapterDoc = await FirebaseFirestore.instance
            .collection('stories')
            .doc(widget.storyId)
            .collection('chapters')
            .doc(widget.chapterId)
            .get();
        final data = chapterDoc.data();
        if (data != null) {
          if (data['authorId'] is String &&
              (data['authorId'] as String).isNotEmpty) {
            _chapterAuthorId = data['authorId'] as String;
          }
          if (data['paragraphAuthors'] is List) {
            _paragraphAuthors = List<String>.from(
                (data['paragraphAuthors'] as List).map((e) => e.toString()));
          }
        }
        dynamic remoteContent = data?['content'];
        final bool hasPrivateContent =
            data?['hasPrivateContent'] == true || data?['isPaidLocked'] == true;
        if (chapterDoc.exists &&
            (remoteContent == null ||
                remoteContent.toString().trim().isEmpty) &&
            hasPrivateContent &&
            !_isLocked) {
          try {
            final privateDoc = await chapterDoc.reference
                .collection('private')
                .doc('content')
                .get();
            final pData = privateDoc.data();
            remoteContent = pData?['content'];
            if (pData?['paragraphAuthors'] is List) {
              _paragraphAuthors = List<String>.from(
                  (pData!['paragraphAuthors'] as List)
                      .map((e) => e.toString()));
            }
          } catch (_) {
            try {
              final res = await FirebaseFunctions.instance
                  .httpsCallable('getChapterContent')
                  .call({
                'storyId': widget.storyId,
                'chapterId': widget.chapterId,
              });
              final resMap = res.data as Map?;
              remoteContent = resMap?['content'];
              if (resMap?['paragraphAuthors'] is List) {
                _paragraphAuthors = List<String>.from(
                    (resMap!['paragraphAuthors'] as List)
                        .map((e) => e.toString()));
              }
              if (resMap?['authorId'] is String &&
                  (resMap!['authorId'] as String).isNotEmpty) {
                _chapterAuthorId = resMap['authorId'] as String;
              }
            } catch (_) {}
          }
        }
        if (chapterDoc.exists &&
            remoteContent != null &&
            remoteContent.toString().trim().isNotEmpty) {
          content = remoteContent;
          if (_authorVoiceNoteUrl == null &&
              data?['authorNoteAudioUrl'] is String) {
            _authorVoiceNoteUrl = data!['authorNoteAudioUrl'] as String;
          }
        } else {
          content = l10n.errorLoadingContent;
        }
      } catch (_) {
        content = l10n.errorLoadingContent;
      }
    } else if (content == "Content not loaded.") {
      content = l10n.errorLoadingContent;
    } else if (content == "Loading...") {
      content = l10n.loading;
    }

    if (widget.chapterId.isNotEmpty) {
      FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .collection('chapters')
          .doc(widget.chapterId)
          .get()
          .then((chapSnap) {
        final chapData = chapSnap.data();
        if (chapData == null || !mounted) return;
        final rawVoice =
            (chapData['authorNoteAudioUrl'] as String? ?? '').trim();
        bool changed = false;
        if ((_authorVoiceNoteUrl == null ||
                _authorVoiceNoteUrl!.trim().isEmpty) &&
            rawVoice.isNotEmpty) {
          _authorVoiceNoteUrl = rawVoice;
          changed = true;
        }
        if (_paragraphAuthors.isEmpty && chapData['paragraphAuthors'] is List) {
          _paragraphAuthors = List<String>.from(
              (chapData['paragraphAuthors'] as List).map((e) => e.toString()));
          changed = true;
        }
        if (_chapterAuthorId.isEmpty &&
            chapData['authorId'] is String &&
            (chapData['authorId'] as String).isNotEmpty) {
          _chapterAuthorId = chapData['authorId'] as String;
          changed = true;
        }
        if (changed) setState(() {});
      }).catchError((_) {});
    }

    if (!mounted) return;

    EditorState newEditorState;
    if (content is Map || content is List) {
      // If content is already a Map/List (e.g. from structured Firestore data), treat it as JSON object directly
      try {
        if (content is Map) {
          if (content.containsKey('authorNoteAudioUrl')) {
            _authorVoiceNoteUrl = content['authorNoteAudioUrl'];
          }
          newEditorState = EditorState(
              document: Document.fromJson(Map<String, dynamic>.from(content)));
        } else {
          newEditorState = EditorState.blank();
        }
      } catch (e) {
        newEditorState = EditorState.blank();
      }
    } else {
      try {
        final str = content.toString();
        if (str.trim().startsWith('{')) {
          newEditorState =
              EditorState(document: Document.fromJson(jsonDecode(str)));
        } else {
          final lines = str
              .split(RegExp(r'\r?\n+'))
              .map((l) => l.trim())
              .where((l) => l.isNotEmpty)
              .toList();
          if (lines.isEmpty) {
            newEditorState = EditorState.blank();
          } else {
            final docMap = {
              'document': {
                'type': 'page',
                'children': lines
                    .map((line) => {
                          'type': 'paragraph',
                          'data': {
                            'delta': [
                              {'insert': line}
                            ]
                          }
                        })
                    .toList(),
              }
            };
            newEditorState = EditorState(document: Document.fromJson(docMap));
          }
        }
      } catch (_) {
        newEditorState = EditorState.blank();
      }
    }
    _editorState?.dispose();
    _editorState = newEditorState;
    _cachedFullText = null; // Reset cache for new content
    _getFullChapterText(); // Pre-calculate cache
    if (mounted) setState(() {});
  }

  // OPTIMIZED: Merged _checkAccessAndInit + _initReadingLogic
  // Old: 3 sequential Firestore gets (story → user → library)
  // New: story first, then user+library in parallel with Future.wait
  Future<void> _checkAccessAndInit() async {
    try {
      final storyDoc = await FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .get();
      if (!storyDoc.exists) return;

      final data = storyDoc.data()!;
      _coAuthorRoster = CoAuthorHelper.getAuthorsRoster(data);
      _storyCategories =
          data['categories'] is List ? List.from(data['categories']) : const [];
      _storyTags = data['tags'] is List ? List.from(data['tags']) : const [];
      _storyFormat = data['storyFormat']?.toString();
      _isStoryCompleted = data['isCompleted'] == true;
      _storyHasAudio = (data['podcast'] is Map &&
              (data['podcast'] as Map)['isEnabled'] == true) ||
          _storyFormat == 'audio';
      final storyStats = data['stats'] as Map<String, dynamic>?;
      _storyTotalWords = (storyStats?['totalWords'] as num?)?.toInt();
      final rawStoryLang = (data['language'] ?? '').toString().trim();
      if (!_ttsLanguageResolvedFromStory && rawStoryLang.isNotEmpty) {
        _ttsLanguageResolvedFromStory = true;
        final adaptedLocale = await _ttsService.setLanguage(rawStoryLang);
        if (mounted) {
          setState(() => _selectedTtsLanguage = adaptedLocale);
        }
      }
      bool isOriginal = data['isOriginal'] ?? false;
      int freeChapters = data['freeChapters'] ?? 3;
      final int customChapterPrice = data['customChapterPrice'] ?? 5;

      // Fetch current reader's profile to extract gender and birthDate for analytics
      String? readerGender;
      String? readerAgeGroup;
      try {
        final readerDoc = await FirebaseFirestore.instance
            .collection('users')
            .doc(currentUserId)
            .get();

        if (readerDoc.exists) {
          final rData = readerDoc.data();
          if (rData != null) {
            // 1. Get gender
            final dbGender = rData['gender'] as String?;
            if (dbGender == 'Kadın')
              readerGender = 'female';
            else if (dbGender == 'Erkek')
              readerGender = 'male';
            else
              readerGender = 'other';

            // 2. Calculate age group
            final age = (rData['age'] as num?)?.toInt();
            if (age != null && age >= 13 && age <= 17)
              readerAgeGroup = '13-17';
            else if (age != null && age >= 18 && age <= 24)
              readerAgeGroup = '18-24';
            else if (age != null && age >= 25 && age <= 34)
              readerAgeGroup = '25-34';
            else if (age != null && age >= 35) readerAgeGroup = '35+';
          }
        }
      } catch (e) {
        debugPrint("Error fetching reader demographics: $e");
      }

      setState(() {
        _chapterPrice = customChapterPrice;
        _readerGender = readerGender;
        _readerAgeGroup = readerAgeGroup;
      });

      if (isOriginal &&
          widget.chapterIndex >= freeChapters &&
          !CoAuthorHelper.isAuthorOrCoAuthor(data, currentUserId)) {
        // Parallel fetch: user doc (for unlock check) + library doc
        final results = await Future.wait([
          FirebaseFirestore.instance
              .collection('users')
              .doc(currentUserId)
              .get(),
          FirebaseFirestore.instance
              .collection('users')
              .doc(currentUserId)
              .collection('library')
              .doc(widget.storyId)
              .get(),
        ]);
        final userDoc = results[0] as DocumentSnapshot;
        final libDoc = results[1] as DocumentSnapshot;
        Map<String, dynamic> unlocked =
            (userDoc.data() as Map<String, dynamic>?)?['unlockedChapters'] ??
                {};

        if (unlocked.containsKey("${widget.storyId}_${widget.chapterId}")) {
          _isLocked = false;
          _initReadingLogicWithLibDoc(libDoc);
        } else {
          _isLocked = true;
        }
      } else {
        _isLocked = false;
        // Fetch library doc for reading logic
        final libDoc = await FirebaseFirestore.instance
            .collection('users')
            .doc(currentUserId)
            .collection('library')
            .doc(widget.storyId)
            .get();
        _initReadingLogicWithLibDoc(libDoc);
      }

      // Fetch initial chapter stats for bottom bar
      final chapterDoc = await FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .collection('chapters')
          .doc(widget.chapterId)
          .get();

      if (chapterDoc.exists) {
        final chapData = chapterDoc.data();
        _localLikesCount = chapData?['likes'] ?? 0;
        _localCommentsCount = chapData?['comments'] ?? 0;
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  void _initReadingLogicWithLibDoc(DocumentSnapshot libDoc) {
    final List readChapters =
        (libDoc.data() as Map<String, dynamic>?)?['readChapters'] ?? [];

    if (!readChapters.contains(widget.chapterId)) {
      _incrementViewCount();
      _markAsRead(true);
    } else {
      _markAsRead(false);
    }
    _checkIfLiked();
    if (widget.initialAction == 'open_comments') {
      Future.delayed(
          const Duration(milliseconds: 300), () => _showCommentsSheet());
    }
  }

  void _incrementViewCount() {
    final firestore = FirebaseFirestore.instance;
    // 1. Update story stats and demographics
    final Map<String, dynamic> storyUpdates = {
      'stats.views': FieldValue.increment(1),
      'stats.totalReadSeconds': FieldValue.increment(60),
    };

    if (_readerGender != null) {
      storyUpdates['demographics.gender.$_readerGender'] =
          FieldValue.increment(1);
    }
    if (_readerAgeGroup != null) {
      storyUpdates['demographics.age.$_readerAgeGroup'] =
          FieldValue.increment(1);
    }

    firestore.collection('stories').doc(widget.storyId).update(storyUpdates);

    // 2. Update author stats (best-effort fallback; cross-user rules forbid client stats writes)
    if (widget.authorId.isNotEmpty && widget.authorId == currentUserId) {
      firestore.collection('users').doc(widget.authorId).update({
        'stats.views': FieldValue.increment(1),
      }).catchError((_) {});
    }

    // 3. Record daily read view
    final now = DateTime.now();
    final dateStr =
        '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
    firestore
        .collection('stories')
        .doc(widget.storyId)
        .collection('daily_stats')
        .doc(dateStr)
        .set({
      'views': FieldValue.increment(1),
      'date': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  void _markAsRead(bool isNew) async {
    final updateData = <String, dynamic>{
      'lastReadAt': FieldValue.serverTimestamp(),
      'lastChapterId': widget.chapterId,
      'lastChapterTitle': widget.chapterTitle,
      'lastChapterIndex': widget.chapterIndex,
      'title': widget.storyTitle,
      'coverUrl': widget.imageUrl,
      'storyId': widget.storyId,
      if (widget.authorId.isNotEmpty) 'authorId': widget.authorId,
      'isAudioLast': false,
    };
    if (isNew) {
      updateData['readChapters'] = FieldValue.arrayUnion([widget.chapterId]);
    }
    await FirebaseFirestore.instance
        .collection('users')
        .doc(currentUserId)
        .collection('library')
        .doc(widget.storyId)
        .set(updateData, SetOptions(merge: true));

    if (isNew) {
      FirebaseFirestore.instance.collection('users').doc(currentUserId).set({
        'stats': {
          'chapters': FieldValue.increment(1),
        },
      }, SetOptions(merge: true));
    }

    HomeWidgetService.instance.updateWidgetData();

    // Award XP for reading a new chapter
    if (isNew) {
      XpService().awardXp(XpAction.readChapter);

      // Record reader on the story for "Readers Also Liked" recommendations
      FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .collection('readers')
          .doc(currentUserId)
          .set({
        'readAt': FieldValue.serverTimestamp(),
        'lastChapterId': widget.chapterId,
      }, SetOptions(merge: true));
    }
  }

  // --- Aksiyonlar ---
  void _toggleLike() async {
    final l10n = AppLocalizations.of(context)!;
    setState(() {
      _isLiked = !_isLiked;
      // OPTIMIZATION: Update local counter for immediate UI feedback
      _localLikesCount += _isLiked ? 1 : -1;
    });

    // Trigger micro-interaction animation & haptics
    if (_isLiked) {
      final tapPos = _lastTapPosition ?? const Offset(100, 700);
      MicroInteractionHelper.triggerLike(context, tapPos);
    } else {
      MicroInteractionHelper.triggerHaptic();
    }
    final storyRef =
        FirebaseFirestore.instance.collection('stories').doc(widget.storyId);
    final chapterRef = storyRef.collection('chapters').doc(widget.chapterId);
    final batch = FirebaseFirestore.instance.batch();

    if (_isLiked) {
      batch.set(chapterRef.collection('chapter_likes').doc(currentUserId),
          {'timestamp': FieldValue.serverTimestamp()});
      batch.update(chapterRef, {'likes': FieldValue.increment(1)});
      batch.update(storyRef, {'stats.likes': FieldValue.increment(1)});
    } else {
      batch.delete(chapterRef.collection('chapter_likes').doc(currentUserId));
      batch.update(chapterRef, {'likes': FieldValue.increment(-1)});
      batch.update(storyRef, {'stats.likes': FieldValue.increment(-1)});
    }
    await batch.commit();

    if (_isLiked) {
      _recordHabitSignal('like');
      final user = FirebaseAuth.instance.currentUser;
      final name = user?.displayName ?? l10n.anonymous;

      NotificationService.sendInAppNotification(
          targetUserId: widget.authorId,
          title: l10n.newLikeTitle,
          body: l10n.likedStoryNotif(name, widget.chapterTitle),
          type: 'like',
          relatedId: widget.storyId,
          chapterId: widget.chapterId,
          storyTitle: widget.storyTitle,
          senderName: name,
          senderImg: user?.photoURL);
    }
  }

  void _checkIfLiked() async {
    final doc = await FirebaseFirestore.instance
        .collection('stories')
        .doc(widget.storyId)
        .collection('chapters')
        .doc(widget.chapterId)
        .collection('chapter_likes')
        .doc(currentUserId)
        .get();
    if (mounted) setState(() => _isLiked = doc.exists);
  }

  Future<void> _unlockChapter() async {
    setState(() => _isLoading = true);
    try {
      final result =
          await FirebaseFunctions.instanceFor(region: 'us-central1')
              .httpsCallable('unlockChapter')
              .call({
        'storyId': widget.storyId,
        'chapterId': widget.chapterId,
        'authorId': widget.authorId,
        'storyTitle': widget.storyTitle,
        'chapterTitle': widget.chapterTitle,
        'price': _chapterPrice,
      });

      if (result.data['success'] == true) {
        setState(() => _isLocked = false);
        await _initAppFlowyController();
        // Fetch library doc for reading logic after unlock
        final libDoc = await FirebaseFirestore.instance
            .collection('users')
            .doc(currentUserId)
            .collection('library')
            .doc(widget.storyId)
            .get();
        _initReadingLogicWithLibDoc(libDoc);
      } else if (result.data['error'] == 'INSUFFICIENT_FUNDS') {
        _showLowBalanceDialog();
      }
    } catch (_) {
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _showLowBalanceDialog() {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
              title: Text(l10n.insufficientCoins),
              content: Text(l10n.insufficientCoinsBody),
              actions: [
                TextButton(
                    onPressed: () => Navigator.pop(ctx),
                    child: Text(l10n.cancel)),
                ElevatedButton(
                    onPressed: () {
                      Navigator.pop(ctx);
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (c) => const CoinStoreScreen()));
                    },
                    child: Text(l10n.goToStore)),
              ],
            ));
  }

  // --- Reklam ve Navigasyon Mantığı ---

  bool get _canServeReadingAds {
    if (kIsWeb || !AppConfig.adsEnabled) return false;
    final premiumState = ref.read(premiumProvider);
    return !premiumState.isLoading && !premiumState.isAdFree;
  }

  void _loadInterstitialAd() {
    if (!_canServeReadingAds) return;
    _cancelAdSdkListener?.call();
    _cancelAdSdkListener = AdHelper.runWhenSdkReady(adSdkReady, () {
      _cancelAdSdkListener = null;
      if (!mounted || !_canServeReadingAds) return;
      final unitId = AdHelper.readingScreenInterstitialId;
      if (unitId.isEmpty) return;
      InterstitialAd.load(
        adUnitId: unitId,
        request: const AdRequest(),
        adLoadCallback: InterstitialAdLoadCallback(
          onAdLoaded: (ad) {
            if (!mounted || !_canServeReadingAds) {
              ad.dispose();
              return;
            }
            _interstitialAd?.dispose();
            _interstitialAd = ad;
          },
          onAdFailedToLoad: (err) => AdHelper.recordAdFailure(
            placement: 'ReadingInterstitialAd',
            adUnitId: unitId,
            code: err.code,
            message: err.message,
            domain: err.domain,
          ),
        ),
      );
    });
  }

  // OPTIMIZED: Skip Firestore if chapter list was passed from previous screen
  Future<void> _fetchAllChapters() async {
    if (widget.preloadedChapters != null &&
        widget.preloadedChapters!.isNotEmpty) {
      if (mounted) {
        setState(() {
          _allChapters = widget.preloadedChapters!;
        });
      }
      return;
    }
    final snap = await FirebaseFirestore.instance
        .collection('stories')
        .doc(widget.storyId)
        .collection('chapters')
        .orderBy('publishedDate')
        .get();
    if (mounted) {
      setState(() {
        _allChapters = snap.docs;
      });
    }
  }

  void _showAdOrNavigate(DocumentSnapshot doc, int index) {
    _nextChapterDocToNavigate = doc;
    _nextChapterIndexToNavigate = index;
    if (_canServeReadingAds && _interstitialAd != null) {
      final adToShow = _interstitialAd!;
      _interstitialAd = null;
      adToShow.fullScreenContentCallback =
          FullScreenContentCallback(onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        _handleNextNavigation();
      }, onAdFailedToShowFullScreenContent: (ad, e) {
        ad.dispose();
        _handleNextNavigation();
      });
      adToShow.show();
    } else {
      _handleNextNavigation();
    }
    if (_canServeReadingAds) {
      _loadInterstitialAd();
    }
  }

  void _handleNextNavigation() {
    final l10n = AppLocalizations.of(context)!;
    if (_nextChapterDocToNavigate != null &&
        _nextChapterIndexToNavigate != null) {
      final data = _nextChapterDocToNavigate!.data() as Map<String, dynamic>;
      Navigator.pushReplacement(
          context,
          MaterialPageRoute(
              builder: (c) => ReadingScreen(
                    storyTitle: widget.storyTitle,
                    chapterTitle: data['title'] ?? l10n.chapter,
                    chapterContent: data['content'] ?? "",
                    storyId: widget.storyId,
                    chapterId: _nextChapterDocToNavigate!.id,
                    imageUrl: widget.imageUrl,
                    authorId: widget.authorId,
                    authorName: widget.authorName,
                    chapterIndex: _nextChapterIndexToNavigate!,
                    authorNoteAudioUrl: data['authorNoteAudioUrl'] as String?,
                    preloadedChapters:
                        _allChapters, // OPTIMIZATION: pass existing list
                  )));
    }
  }

  void _updateBadgeStats() async {
    if (_startTime == null) return;
    final DateTime now = DateTime.now();
    final int seconds = now.difference(_startTime!).inSeconds;
    final double minutes = seconds / 60.0;

    String text = _getFullChapterText();
    if (text.trim().isEmpty) return;

    // 1. Calculate actual words based on scroll progress
    final int totalWordsInChapter =
        text.split(RegExp(r'\s+')).where((s) => s.isNotEmpty).length;

    // We assume the user has read up to _maxScrollProgress.
    // We add a small buffer (e.g. 10%) for what's visible on screen at start
    double effectiveProgress = (_maxScrollProgress + 0.1).clamp(0.0, 1.0);
    int scrolledWords = (totalWordsInChapter * effectiveProgress).round();

    // 2. Apply Anti-Manipulation Cap (Realistic Reading Speed)
    // Average human reads 200-250 WPM. We'll allow up to 400 WPM for fast readers.
    // If they scrolled 1000 words in 10 seconds, we only count what's reasonable.
    const int maxWpm = 400;
    int timeCappedWords = (minutes * maxWpm).round();

    // The final words awarded is the MINIMUM of what they scrolled and what they could have physically read
    int finalWords = scrolledWords;
    if (finalWords > timeCappedWords && seconds > 5) {
      finalWords = timeCappedWords;
      debugPrint(
          "🚀 Anti-Manipulation: Word count capped from $scrolledWords to $timeCappedWords (Speed too high)");
    }

    final int addedMinutes = minutes >= 0.5 ? minutes.round() : 0;
    if (seconds >= 5 || finalWords > 0) {
      final now = DateTime.now();
      final dateKey =
          '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
      final platform = kIsWeb
          ? 'web'
          : (defaultTargetPlatform == TargetPlatform.iOS ? 'ios' : 'android');
      final localeCode =
          mounted ? Localizations.localeOf(context).languageCode : 'tr';
      final totalParas = _editorState?.document.root.children.length ?? 0;
      FirebaseFunctions.instanceFor(region: 'us-central1')
          .httpsCallable('recordChapterSession')
          .call({
        'storyId': widget.storyId,
        'chapterId': widget.chapterId,
        'chapterIndex': widget.chapterIndex,
        'chapterTitle': widget.chapterTitle,
        'dwellSeconds': seconds.clamp(1, 3600),
        'wordsRead': finalWords,
        'reachedEnd': _maxScrollProgress >= 0.85 && seconds >= 8,
        'isFirstOpen': true,
        'platform': platform,
        'mode': 'text',
        'locale': localeCode,
        'totalParagraphs': totalParas,
        'lastActiveParagraph':
            ((_maxScrollProgress * totalParas).floor())
                .clamp(0, totalParas == 0 ? 0 : totalParas - 1),
        'dateKey': dateKey,
      }).then((_) {}, onError: (_) {});

      debugPrint(
          "📊 Server Telemetry Synced: $addedMinutes min, $finalWords words (Scroll: ${(_maxScrollProgress * 100).toInt()}%)");
    }
  }

  // --- Görünüm Modalları ---
  void _showAppearanceSettings() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: true,
      enableDrag: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => DraggableScrollableSheet(
        initialChildSize: 0.75,
        maxChildSize: 0.9,
        minChildSize: 0.3,
        expand: false,
        builder: (context, scrollController) => AppearanceSettingsSheet(
          scrollController: scrollController,
          bgColor: _bgColor,
          textColor: _textColor,
          fontSize: _fontSize,
          fontFamily: _fontFamily,
          fontOptions: _fontOptions,
          warmthLevel: _warmthLevel,
          ttsService: _ttsService,
          selectedTtsLanguage: _selectedTtsLanguage,
          onThemeChanged: (themeId, bg, text) => setState(() {
            _bgColor = bg;
            _textColor = text;
          }),
          onWarmthChanged: (val) => setState(() => _warmthLevel = val),
          onFontSizeChanged: (val) => setState(() => _fontSize = val),
          onFontFamilyChanged: (val) => setState(() => _fontFamily = val),
          onTtsLanguageChanged: (lang) {
            setState(() => _selectedTtsLanguage = lang);
            if (_showTtsOverlay && _activeTtsParagraphIndex >= 0) {
              _startTtsReading(startParagraphIndex: _activeTtsParagraphIndex);
            }
          },
        ),
      ),
    );
  }

  void _scrollToParagraph(int paragraphIndex) {
    final ctx = _paragraphKeys[paragraphIndex]?.currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(
        ctx,
        duration: const Duration(milliseconds: 360),
        curve: Curves.easeOutCubic,
        alignment: 0.25,
      );
    }
  }

  void _handleCommentCountChanged(int delta, int? paragraphIndex) {
    if (!mounted) return;
    setState(() {
      _localCommentsCount = (_localCommentsCount + delta).clamp(0, 1000000);
      if (paragraphIndex != null && paragraphIndex >= 0) {
        final next =
            ((_paragraphCommentCounts[paragraphIndex] ?? 0) + delta)
                .clamp(0, 1000000);
        if (next == 0) {
          _paragraphCommentCounts.remove(paragraphIndex);
        } else {
          _paragraphCommentCounts[paragraphIndex] = next;
        }
      }
    });
  }

  void _showCommentsSheet({
    String? initialQuote,
    int? initialParagraphIndex,
    int? filterParagraphIndex,
  }) {
    _selectionNotifier.value = null;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => CommentsBottomSheet(
        storyId: widget.storyId,
        chapterId: widget.chapterId,
        authorId: widget.authorId,
        storyTitle: widget.storyTitle,
        chapterTitle: widget.chapterTitle,
        initialQuote: initialQuote,
        initialParagraphIndex: initialParagraphIndex,
        filterParagraphIndex: filterParagraphIndex,
        onCommentCountChanged: _handleCommentCountChanged,
        onJumpToParagraph: _scrollToParagraph,
      ),
    );
  }

  Future<void> _reportChapter() => ReportContentDialog.show(
        context,
        targetType: 'chapter',
        targetId: widget.chapterId,
        storyId: widget.storyId,
        chapterId: widget.chapterId,
      );

  void _showInlineCommentDialog(String selectedText, [int? selectionIndex]) {
    _showCommentsSheet(
      initialQuote: selectedText,
      initialParagraphIndex: selectionIndex,
    );
  }

  Widget _buildAuthorVoiceNotePlayer(String url) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    return Padding(
      padding: const EdgeInsets.all(16),
      child: FolioBentoCard(
        borderRadius: FolioMetrics.midRadius,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        backgroundColor: kIsWeb
            ? (_bgColor == const Color(0xFF121212)
                ? Colors.grey[850]!
                : Colors.white)
            : t.surfaceCard,
        borderColor: kIsWeb
            ? Colors.orange.withValues(alpha: 0.3)
            : t.signalCoral.withValues(alpha: 0.45),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: t.signalCoral.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(FolioMetrics.innerRadius),
              ),
              child: Icon(Icons.mic_rounded, color: t.signalCoral, size: 20),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.webAuthorVoiceNoteTitle,
                    style: FolioTypography.body(
                      fontWeight: FontWeight.w700,
                      color: _textColor,
                    ),
                  ),
                  Text(
                    "${l10n.webAuthorVoiceNoteDesc} · ${widget.authorName}",
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: FolioTypography.body(
                      fontSize: 12,
                      color: _textColor.withValues(alpha: 0.65),
                    ),
                  ),
                ],
              ),
            ),
            ValueListenableBuilder<bool>(
              valueListenable: _authorVoiceNoteService.isPlayingNotifier,
              builder: (context, isPlaying, _) {
                return FolioIconButton(
                  icon: isPlaying
                      ? Icons.pause_rounded
                      : Icons.play_arrow_rounded,
                  onPressed: () {
                    _authorVoiceNoteService.playVoiceNote(
                        "author_note_${widget.chapterId}", url);
                  },
                  size: 40,
                  backgroundColor: t.signalCoral,
                  iconColor: Colors.white,
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMatureContentBlockedView() {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    return Scaffold(
      backgroundColor: t.bgCanvas,
      appBar: AppBar(
        backgroundColor: t.bgCanvas,
        title: Text(l10n.adultContentWarning),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: FolioBentoCard(
            padding: const EdgeInsets.all(28),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.lock_rounded, size: 46, color: t.signalCoral),
                const SizedBox(height: 14),
                Text(
                  l10n.adultContentWarning,
                  textAlign: TextAlign.center,
                  style: FolioTypography.display(
                    fontSize: 20,
                    color: t.inkPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.ageBadgeUpper('18'),
                  style: FolioTypography.mono(
                    fontSize: 14,
                    color: t.signalCoral,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGuestBlockedView(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    return Scaffold(
      backgroundColor: kIsWeb ? _bgColor : t.bgCanvas,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leadingWidth: 58,
        leading: Center(
          child: Padding(
            padding: const EdgeInsets.only(left: 10),
            child: kIsWeb
                ? IconButton(
                    icon: Icon(Icons.arrow_back, color: _textColor),
                    onPressed: () => Navigator.pop(context),
                  )
                : FolioIconButton(
                    icon: Icons.arrow_back_rounded,
                    onPressed: () => Navigator.pop(context),
                    size: 38,
                    backgroundColor: t.surfaceCard,
                    iconColor: t.inkPrimary,
                  ),
          ),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: FolioBentoCard(
              borderRadius: FolioMetrics.outerRadius,
              padding: const EdgeInsets.all(28),
              backgroundColor: t.surfaceCard,
              borderColor: t.borderSubtle,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: t.signalCoral.withValues(alpha: 0.14),
                      borderRadius:
                          BorderRadius.circular(FolioMetrics.midRadius),
                    ),
                    child: Icon(Icons.lock_rounded,
                        size: 32, color: t.signalCoral),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    l10n.girisYapmanizGerekiyor,
                    style: FolioTypography.display(
                        fontSize: 22, color: t.inkPrimary),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    l10n.readingLoginRequired,
                    style: FolioTypography.body(
                      color: t.inkSecondary,
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  FolioTactileButton(
                    label: l10n.login,
                    leadingIcon: Icons.login_rounded,
                    variant: FolioButtonVariant.primaryCoral,
                    expanded: true,
                    trailingArrow: true,
                    onPressed: () => LoginDialog.show(context),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (currentUserId.isEmpty) {
      return _buildGuestBlockedView(context);
    }

    if (_isMatureContentBlocked) {
      return _buildMatureContentBlockedView();
    }

    if (_isLoading) {
      return Scaffold(
        backgroundColor: _bgColor,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                SkeletonShim(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 16),
                      CommentListSkeleton(count: 5),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    if (_isLocked) {
      return ChapterLockedView(
          chapterTitle: widget.chapterTitle,
          onUnlock: _unlockChapter,
          isLoading: _isLoading,
          coinCost: _chapterPrice);
    }

    // Riverpod listener for library status
    final storyState = ref.watch(storyDetailsProvider(widget.storyId));

    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktopWeb = kIsWeb || screenWidth >= 900;

    final bodyWidget = Stack(
      children: [
        Column(
          children: [
            // 1. Toolbar
            _buildToolbarArea(),

            // 2. Reading Progress Bar
            _buildTopProgressBar(),

            // 3. Reader Area (Performance optimized with CustomScrollView)
            Expanded(
              child: CustomScrollView(
                controller: _scrollController,
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  // Chapter Header
                  SliverToBoxAdapter(child: _buildChapterHeader()),

                  // Co-Author Color Legend Bar (only for multi-author stories)
                  if (_coAuthorRoster.length > 1)
                    SliverToBoxAdapter(child: _buildCoAuthorLegendBar()),

                  // Main Content (SliverList for virtualization)
                  _buildWattpadStyleContentSliver(),

                  // Author Note Audio if exists
                  if (_authorVoiceNoteUrl != null &&
                      _authorVoiceNoteUrl!.trim().isNotEmpty)
                    SliverToBoxAdapter(
                        child: _buildAuthorVoiceNotePlayer(
                            _authorVoiceNoteUrl!.trim())),

                  _buildDecisionPollSliver(),

                  const SliverToBoxAdapter(child: SizedBox(height: 60)),

                  // Navigation Footer (Previous / Next)
                  SliverToBoxAdapter(child: _buildNavigationFooter()),

                  const SliverToBoxAdapter(child: SizedBox(height: 40)),
                ],
              ),
            ),

            // Visible Adaptive Banner above bottom bar (collapses automatically for Premium / disabled / failed)
            _buildBannerAd(),

            // 4. Fixed Bottom Action Bar (Glassy)
            _buildFixedBottomBar(storyState.isInLibrary),
          ],
        ),
        if (_showAutoScrollOverlay && _autoScrollController != null)
          Positioned(
            bottom: 75,
            left: 16,
            right: 16,
            child: Center(
              child: SmartAutoScrollOverlay(
                controller: _autoScrollController!,
                isDark: _activeTheme == ReadingTheme.dark,
                onClose: () => setState(() => _showAutoScrollOverlay = false),
              ),
            ),
          ),
        if (_showTtsOverlay)
          Positioned(
            bottom: 75,
            left: 16,
            right: 16,
            child: Center(
              child: _buildTtsFloatingOverlay(),
            ),
          ),
        // Floating Text-Selection Action Pill (100% reliable on iOS & Android)
        ValueListenableBuilder<({String text, int paragraphIndex})?>(
          valueListenable: _selectionNotifier,
          builder: (context, sel, _) {
            if (sel == null || sel.text.isEmpty) {
              return const SizedBox.shrink();
            }
            final t = context.folio;
            final l10n = AppLocalizations.of(context)!;
            return Positioned(
              bottom: 76,
              left: 16,
              right: 16,
              child: Center(
                child: Material(
                  color: const Color(0xFF141722),
                  elevation: 8,
                  borderRadius: BorderRadius.circular(24),
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.14),
                        width: 0.8,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        InkWell(
                          onTap: () => _showInlineCommentDialog(
                              sel.text, sel.paragraphIndex),
                          borderRadius: BorderRadius.circular(18),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 7),
                            decoration: BoxDecoration(
                              color: t.signalCoral,
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.chat_bubble_outline_rounded,
                                    size: 14, color: Colors.white),
                                const SizedBox(width: 6),
                                Text(
                                  l10n.commentV2ActionQuoteComment,
                                  style: FolioTypography.body(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 4),
                        IconButton(
                          icon: Icon(Icons.format_quote_rounded,
                              size: 18, color: t.signalCoral),
                          visualDensity: VisualDensity.compact,
                          onPressed: () {
                            final q = sel.text;
                            _selectionNotifier.value = null;
                            _showQuotePreview(q);
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.close_rounded,
                              size: 16, color: Colors.white70),
                          visualDensity: VisualDensity.compact,
                          onPressed: () => _selectionNotifier.value = null,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
        if (_warmthLevel > 0)
          Positioned.fill(
            child: IgnorePointer(
              child: Container(
                color: Colors.amber[700]!.withValues(alpha: _warmthLevel),
              ),
            ),
          ),
      ],
    );

    return Scaffold(
      backgroundColor: _bgColor,
      body: isDesktopWeb
          ? Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 880),
                child: Container(
                  decoration: BoxDecoration(
                    color: _bgColor,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.08),
                        blurRadius: 20,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: bodyWidget,
                ),
              ),
            )
          : bodyWidget,
    );
  }

  Widget _buildTtsFloatingOverlay() {
    final t = context.folio;
    final paragraphs = _getSpeakableParagraphs();
    final curIdx =
        paragraphs.indexWhere((e) => e.key == _activeTtsParagraphIndex);
    final posLabel = paragraphs.isEmpty
        ? '0/0'
        : '${(curIdx >= 0 ? curIdx : 0) + 1}/${paragraphs.length}';
    final langTag = _selectedTtsLanguage.toUpperCase();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: t.contrastBlock,
        borderRadius: BorderRadius.circular(FolioMetrics.capsuleRadius),
        border: Border.all(
          color: t.signalCoral.withValues(alpha: 0.45),
          width: FolioMetrics.hairline,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.24),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            iconSize: 28,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
            style: IconButton.styleFrom(
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              minimumSize: const Size(32, 32),
              padding: EdgeInsets.zero,
            ),
            icon: Icon(
              _ttsService.isSpeaking
                  ? Icons.pause_circle_filled_rounded
                  : Icons.play_circle_filled_rounded,
              color: t.signalCoral,
            ),
            onPressed: () {
              if (_ttsService.isSpeaking) {
                _ttsService.pause();
              } else if (_ttsService.isPaused) {
                _ttsService.resume();
              } else {
                _startTtsReading();
              }
            },
          ),
          const SizedBox(width: 4),
          IconButton(
            iconSize: 20,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
            style: IconButton.styleFrom(
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              minimumSize: const Size(28, 28),
              padding: EdgeInsets.zero,
            ),
            icon: Icon(
              Icons.skip_previous_rounded,
              color: t.contrastInk.withValues(alpha: 0.85),
            ),
            onPressed: _previousTtsParagraph,
          ),
          const SizedBox(width: 4),
          Flexible(
            child: GestureDetector(
              onTap: _showAppearanceSettings,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 9, vertical: 4.5),
                decoration: BoxDecoration(
                  color: t.contrastInk.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(FolioMetrics.innerRadius),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.graphic_eq_rounded,
                        size: 13, color: t.signalCoral),
                    const SizedBox(width: 5),
                    Flexible(
                      child: Text(
                        '$langTag · $posLabel',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: FolioTypography.mono(
                          fontSize: 10.5,
                          color: t.contrastInk,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 4),
          IconButton(
            iconSize: 20,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
            style: IconButton.styleFrom(
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              minimumSize: const Size(28, 28),
              padding: EdgeInsets.zero,
            ),
            icon: Icon(
              Icons.skip_next_rounded,
              color: t.contrastInk.withValues(alpha: 0.85),
            ),
            onPressed: _advanceTtsParagraph,
          ),
          const SizedBox(width: 4),
          IconButton(
            iconSize: 18,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
            style: IconButton.styleFrom(
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              minimumSize: const Size(28, 28),
              padding: EdgeInsets.zero,
            ),
            icon: Icon(
              Icons.close_rounded,
              color: t.contrastInk.withValues(alpha: 0.7),
            ),
            onPressed: _stopTtsReading,
          ),
        ],
      ),
    );
  }

  Widget _buildCoAuthorLegendBar() {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: _textColor.withValues(alpha: 0.045),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _textColor.withValues(alpha: 0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.people_alt_rounded,
                      size: 14, color: Color(0xFF2563EB)),
                  const SizedBox(width: 6),
                  Text(
                    l10n.coAuthorColorsUpper,
                    style: FolioTypography.mono(
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      color: const Color(0xFF2563EB),
                    ),
                  ),
                ],
              ),
              GestureDetector(
                onTap: () =>
                    setState(() => _showCoAuthorColors = !_showCoAuthorColors),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(99),
                    border:
                        Border.all(color: _textColor.withValues(alpha: 0.2)),
                  ),
                  child: Text(
                    _showCoAuthorColors ? l10n.hideItem : l10n.showItem,
                    style: FolioTypography.mono(
                      fontSize: 9.5,
                      fontWeight: FontWeight.w700,
                      color: _textColor.withValues(alpha: 0.8),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: _coAuthorRoster.map((entry) {
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(
                  color: entry.color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(99),
                  border: Border.all(color: entry.color.withValues(alpha: 0.4)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: entry.color,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      entry.name,
                      style: FolioTypography.body(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: _textColor,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildWattpadStyleContentSliver() {
    final nodes = _editorState?.document.root.children.toList() ?? [];

    if (nodes.isEmpty) {
      return const SliverToBoxAdapter(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 16),
          child: CommentListSkeleton(count: 4),
        ),
      );
    }

    final bool enableCoAuthorHighlight =
        _coAuthorRoster.length > 1 && _showCoAuthorColors;
    final Map<String, CoAuthorEntry> rosterByUid = {
      for (final entry in _coAuthorRoster) entry.uid: entry,
    };
    final List<int> nonEmptySeqIndices = List<int>.filled(nodes.length, -1);
    int seq = 0;
    for (int i = 0; i < nodes.length; i++) {
      final txt = nodes[i].delta?.toPlainText() ?? '';
      if (txt.trim().isNotEmpty) {
        nonEmptySeqIndices[i] = seq++;
      }
    }

    String resolveUidForSeq(int s) {
      if (s >= 0 &&
          s < _paragraphAuthors.length &&
          _paragraphAuthors[s].isNotEmpty) {
        return _paragraphAuthors[s];
      }
      return _chapterAuthorId.isNotEmpty ? _chapterAuthorId : widget.authorId;
    }

    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          final node = nodes[index];
          final text = node.delta?.toPlainText() ?? '';

          if (text.trim().isEmpty) {
            return const SizedBox(height: 16);
          }

          final commentCount = _paragraphCommentCounts[index] ?? 0;
          ReaderAnalyticsService.instance.onParagraphVisible(index);

          final paraKey = _paragraphKeys.putIfAbsent(index, () => GlobalKey());

          Color? paraAuthorColor;
          String? paraAuthorLabel;
          if (enableCoAuthorHighlight) {
            final sIdx = nonEmptySeqIndices[index];
            final uid = resolveUidForSeq(sIdx);
            final prevUid = sIdx > 0 ? resolveUidForSeq(sIdx - 1) : '';
            final entry = rosterByUid[uid] ?? _coAuthorRoster.first;
            paraAuthorColor = entry.color;
            if (sIdx == 0 || uid != prevUid) {
              paraAuthorLabel = entry.name;
            }
          }

          return KeyedSubtree(
            key: paraKey,
            child: ParagraphWithComments(
              text: text,
              paragraphIndex: index,
              commentCount: commentCount,
              fontSize: _fontSize,
              fontFamily: _fontFamily,
              textColor: _textColor,
              storyId: widget.storyId,
              chapterId: widget.chapterId,
              authorId: widget.authorId,
              storyTitle: widget.storyTitle,
              chapterTitle: widget.chapterTitle,
              ttsHighlightNotifier: _ttsHighlightNotifier,
              coAuthorColor: paraAuthorColor,
              coAuthorLabel: paraAuthorLabel,
              onCommentTap: () {
                _showCommentsSheet(
                  initialQuote: text,
                  initialParagraphIndex: index,
                  filterParagraphIndex: commentCount > 0 ? index : null,
                );
              },
              onSelectionComment: (selectedText, paragraphIndex) {
                _showInlineCommentDialog(selectedText, paragraphIndex);
              },
              onSelectionShare: (selectedText, paragraphIndex) {
                _selectionNotifier.value = null;
                _showQuotePreview(selectedText);
              },
              onSelectionShareToCodys: (selectedText, paragraphIndex) {
                _selectionNotifier.value = null;
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CreateTeaserScreen(
                      storyId: widget.storyId,
                      storyData: {
                        'title': widget.storyTitle,
                        'authorName': widget.authorName,
                      },
                      initialText: selectedText,
                      storyAuthorName: widget.authorName,
                    ),
                  ),
                );
              },
              onSelectionChanged: (selectedText, paragraphIndex) {
                // OPTIMIZATION: ValueNotifier updates ONLY the tiny floating pill without rebuilding reader prose!
                _selectedQuote = selectedText;
                final clean = selectedText?.trim() ?? '';
                if (clean.length >= 2) {
                  _selectionNotifier.value =
                      (text: clean, paragraphIndex: paragraphIndex);
                } else if (_selectionNotifier.value?.paragraphIndex ==
                    paragraphIndex) {
                  _selectionNotifier.value = null;
                }
              },
            ),
          );
        },
        childCount: nodes.length,
      ),
    );
  }

  Widget _buildTopProgressBar() {
    return ValueListenableBuilder<double>(
      valueListenable: _scrollProgressNotifier,
      builder: (context, progress, _) {
        return Container(
          height: 2.5,
          width: double.infinity,
          alignment: Alignment.centerLeft,
          color: _textColor.withValues(alpha: 0.06),
          child: FractionallySizedBox(
            widthFactor: progress.clamp(0.0, 1.0),
            child: Container(
              decoration: BoxDecoration(
                color: kIsWeb ? null : context.folio.signalCoral,
                gradient: kIsWeb
                    ? const LinearGradient(
                        colors: [Color(0xFFFFB74D), Color(0xFFFF9800)],
                      )
                    : null,
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildToolbarArea() {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      height: 64 + MediaQuery.of(context).padding.top,
      padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
      decoration: BoxDecoration(
        color: _bgColor,
        border: Border(
            bottom: BorderSide(color: _textColor.withValues(alpha: 0.05))),
      ),
      child: Row(
        children: [
          IconButton(
            icon: Icon(Icons.arrow_back_ios_new_rounded,
                color: _textColor, size: 20),
            onPressed: () => Navigator.pop(context),
          ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.storyTitle,
                    style: FolioTypography.display(
                        fontSize: 14.5,
                        color: _textColor),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis),
                Text(widget.chapterTitle,
                    style: FolioTypography.mono(
                        fontSize: 10.5,
                        color: _textColor.withValues(alpha: 0.55)),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
          PopupMenuButton<String>(
            icon: Icon(Icons.more_vert_rounded, color: _textColor),
            onSelected: (action) {
              if (action == 'focus') {
                _showFocusTimerDialog();
              } else if (action == 'report') {
                _reportChapter();
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'focus',
                child: Row(
                  children: [
                    Icon(
                      _isTimerActive
                          ? Icons.timer_rounded
                          : Icons.timer_outlined,
                      color: _isTimerActive
                          ? context.folio.signalCoral
                          : _textColor,
                    ),
                    const SizedBox(width: 10),
                    Text(l10n.focusModeTooltip),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'report',
                child: Row(
                  children: [
                    Icon(Icons.flag_outlined,
                        color: context.folio.statusDanger),
                    const SizedBox(width: 10),
                    Text(l10n.reportPost),
                  ],
                ),
              ),
            ],
          ),
          IconButton(
            icon: Icon(Icons.text_format_rounded, color: _textColor),
            onPressed: () => _showAppearanceSettings(),
          ),
          IconButton(
            icon: Icon(
              _showAutoScrollOverlay
                  ? Icons.remove_red_eye_rounded
                  : Icons.remove_red_eye_outlined,
              color: _showAutoScrollOverlay
                  ? context.folio.signalCoral
                  : _textColor,
            ),
            tooltip: l10n.ellerSerbestAkilliKaydirma,
            onPressed: _toggleAutoScroll,
          ),
          IconButton(
            icon: Icon(
              _ttsService.isSpeaking
                  ? Icons.pause_circle_filled_rounded
                  : Icons.volume_up_rounded,
              color: (_showTtsOverlay || _ttsService.isSpeaking)
                  ? context.folio.signalCoral
                  : _textColor,
            ),
            tooltip: l10n.sesliOkumaTts,
            onPressed: () {
              if (_ttsService.isSpeaking) {
                _ttsService.pause();
              } else if (_ttsService.isPaused) {
                _ttsService.resume();
              } else {
                _startTtsReading();
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _buildChapterHeader() {
    final t = context.folio;
    return Padding(
      padding: const EdgeInsets.fromLTRB(32, 40, 32, 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            folioUpper(
              context,
              AppLocalizations.of(context)!
                  .chapterWithNumber(widget.chapterIndex + 1),
            ),
            style: FolioTypography.mono(
              fontSize: 11.5,
              fontWeight: FontWeight.w800,
              color: t.signalCoral,
              letterSpacing: 1.8,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            widget.chapterTitle,
            style: FolioTypography.display(
              fontSize: 32,
              fontWeight: FontWeight.w700,
              color: _textColor,
              height: 1.15,
            ),
          ),
          const SizedBox(height: 22),
          UnconstrainedBox(
            alignment: Alignment.centerLeft,
            child: Container(
              height: 2.5,
              width: 44,
              decoration: BoxDecoration(
                color: t.signalCoral.withValues(alpha: 0.65),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationFooter() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          if (widget.chapterIndex > 0)
            Expanded(child: _navFooterBtn(false))
          else
            const Spacer(),
          const SizedBox(width: 16),
          if (widget.chapterIndex < (_allChapters.length - 1))
            Expanded(child: _navFooterBtn(true))
          else
            const Spacer(),
        ],
      ),
    );
  }

  Widget _navFooterBtn(bool isNext) {
    return InkWell(
      onTap: () {
        final index =
            isNext ? widget.chapterIndex + 1 : widget.chapterIndex - 1;
        _showAdOrNavigate(_allChapters[index], index);
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: _textColor.withValues(alpha: 0.04),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: _textColor.withValues(alpha: 0.06)),
        ),
        child: Column(
          crossAxisAlignment:
              isNext ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            Text(
              folioUpper(
                context,
                isNext
                    ? AppLocalizations.of(context)!.nextChapter
                    : AppLocalizations.of(context)!.prevChapter,
              ),
              style: FolioTypography.mono(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                color: _textColor.withValues(alpha: 0.45),
                letterSpacing: 1,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment:
                  isNext ? MainAxisAlignment.end : MainAxisAlignment.start,
              children: [
                if (!isNext)
                  Icon(Icons.arrow_back_rounded, size: 16, color: _textColor),
                if (!isNext) const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    AppLocalizations.of(context)!.chapterWithNumber(
                        widget.chapterIndex + (isNext ? 2 : 0)),
                    style: FolioTypography.display(
                      fontSize: 14,
                      color: _textColor,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (isNext) const SizedBox(width: 8),
                if (isNext)
                  Icon(Icons.arrow_forward_rounded,
                      size: 16, color: _textColor),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFixedBottomBar(bool isInLibrary) {
    return Container(
      padding: EdgeInsets.fromLTRB(
          16, 12, 16, MediaQuery.of(context).padding.bottom + 12),
      decoration: BoxDecoration(
        color: _bgColor.withValues(alpha: 0.95),
        border:
            Border(top: BorderSide(color: _textColor.withValues(alpha: 0.05))),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _bottomAction(
              Icons.favorite_rounded,
              "${_localLikesCount}",
              _isLiked ? Colors.red : _textColor.withValues(alpha: 0.5),
              () => _toggleLike(), onTapDown: (details) {
            _lastTapPosition = details.globalPosition;
          }),
          _bottomAction(Icons.chat_bubble_rounded, "${_localCommentsCount}",
              _textColor.withValues(alpha: 0.5), () => _showCommentsSheet()),
          if (widget.authorName.toLowerCase() != "codex library")
            _bottomAction(Icons.card_giftcard_rounded, "", Colors.pink,
                () => _showGiftDialog()),
          _bottomAction(
              isInLibrary
                  ? Icons.bookmark_rounded
                  : Icons.bookmark_add_outlined,
              "",
              isInLibrary ? Colors.green : _textColor.withValues(alpha: 0.5),
              () => _toggleBookmark(), onTapDown: (details) {
            _lastTapPosition = details.globalPosition;
          }),
          _bottomAction(Icons.share_rounded, "",
              _textColor.withValues(alpha: 0.5), () => _showShareOptions()),
        ],
      ),
    );
  }

  void _toggleBookmark() {
    ref
        .read(storyDetailsProvider(widget.storyId).notifier)
        .toggleLibrary(widget.storyTitle, widget.imageUrl);

    final details = ref.read(storyDetailsProvider(widget.storyId));
    if (details.isInLibrary) {
      final tapPos = _lastTapPosition ?? const Offset(300, 700);
      MicroInteractionHelper.triggerLibrary(context, tapPos);
    } else {
      MicroInteractionHelper.triggerHaptic();
    }
  }

  void _showGiftDialog() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) => TipDialog(
        onTipSelected: (amount) => _sendTip(amount),
      ),
    );
  }

  Future<void> _sendTip(int amount) async {
    final l10n = AppLocalizations.of(context)!;
    try {
      await ref.read(storyDetailsProvider(widget.storyId).notifier).sendTip(
          authorId: widget.authorId,
          amount: amount,
          storyTitle: widget.storyTitle);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(l10n.tipSent), backgroundColor: Colors.green));

        // Notification logic
        final currentUser = FirebaseAuth.instance.currentUser;
        if (currentUser != null) {
          final senderName = currentUser.displayName ?? l10n.anonymousLabel;
          // 1. Notify Author
          NotificationService.sendInAppNotification(
            targetUserId: widget.authorId,
            title: l10n.giftReceivedTitle,
            body: l10n.giftReceivedBody(senderName, widget.storyTitle, amount),
            type: "gift",
            senderName: senderName,
            senderImg: currentUser.photoURL,
            relatedId: widget.storyId,
            storyTitle: widget.storyTitle,
          );

          // 2. Notify Sender (Self)
          NotificationService.sendInAppNotification(
            targetUserId: currentUser.uid,
            title: l10n.giftSentTitle,
            body: l10n.giftSentBody(widget.authorName, amount),
            type: "system",
            relatedId: widget.storyId,
            allowSelfNotification: true,
          );
        }
      }
    } catch (e) {
      if (e.toString().contains("INSUFFICIENT_BALANCE") ||
          e.toString().contains("YETERSİZ")) {
        _showLowBalanceDialog();
      } else {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(e.toString())));
      }
    }
  }

  Widget _buildBannerAd() {
    if (kIsWeb || !AppConfig.adsEnabled) return const SizedBox.shrink();
    return BannerAdWidget(
      adUnitId: AdHelper.readingScreenBannerId,
      isAdaptive: true,
      margin: const EdgeInsets.symmetric(vertical: 4.0),
    );
  }

  Widget _bottomAction(
      IconData icon, String label, Color color, VoidCallback onTap,
      {void Function(TapDownDetails)? onTapDown}) {
    return InkWell(
      onTap: onTap,
      onTapDown: onTapDown,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 24),
          if (label.isNotEmpty && label != "0")
            Text(label,
                style: GoogleFonts.outfit(
                    fontSize: 10, color: color, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  void _showShareOptions() {
    final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  color: Colors.grey[400],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Text(
                l10n.sharePost,
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              const SizedBox(height: 20),
              ListTile(
                leading: Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.format_quote_rounded,
                      color: Colors.white),
                ),
                title: Text(l10n.shareQuote),
                subtitle: Text(
                  _selectedQuote != null && _selectedQuote!.isNotEmpty
                      ? l10n.shareSelectedText
                      : l10n.selectTextFirst,
                  style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                ),
                onTap: () {
                  Navigator.pop(ctx);
                  _showQuotePreview(_selectedQuote ?? "");
                },
              ),
              const SizedBox(height: 8),
              ListTile(
                leading: Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFFF6B6B), Color(0xFFFF8E53)],
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.forum_rounded, color: Colors.white),
                ),
                title: Text(l10n.sharePost),
                subtitle: Text(
                  l10n.shareAsDiscussionDescription,
                  style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                ),
                onTap: () {
                  Navigator.pop(ctx);
                  _shareAsDiscussionPost();
                },
              ),
              const SizedBox(height: 8),
              ListTile(
                leading: Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF00C9FF), Color(0xFF92FE9D)],
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.send_rounded, color: Colors.white),
                ),
                title: Text(l10n.sendToFriend),
                subtitle: Text(
                  l10n.shareStoryToFriendDescription,
                  style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                ),
                onTap: () {
                  Navigator.pop(ctx);
                  _shareStoryToFriend();
                },
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }

  void _shareAsDiscussionPost() {
    final storyData = {
      'storyId': widget.storyId,
      'title': widget.storyTitle,
      'coverUrl': widget.imageUrl,
      'author': widget.authorName,
    };
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => CreatePostSheet(initialStory: storyData),
    );
  }

  void _shareStoryToFriend() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => _StoryFriendSelectionSheet(
        storyId: widget.storyId,
        storyTitle: widget.storyTitle,
        storyCover: widget.imageUrl,
        storyAuthor: widget.authorName,
      ),
    );
  }

  void _showQuotePreview(String text) {
    final l10n = AppLocalizations.of(context)!;
    if (text.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.selectTextToShare)));
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => QuoteStudioScreen(
          quote: text,
          storyTitle: widget.storyTitle,
          authorName: widget.authorName,
          coverUrl: widget.imageUrl,
        ),
      ),
    );
  }

  void _toggleAutoScroll() {
    setState(() {
      _showAutoScrollOverlay = !_showAutoScrollOverlay;
      if (_showAutoScrollOverlay) {
        _autoScrollController ??= SmartAutoScrollController(
          scrollController: _scrollController,
          onStateChanged: () {
            if (mounted) setState(() {});
          },
          vsync: this,
        );
        _autoScrollController!.start();
      } else {
        _autoScrollController?.stop();
      }
    });
  }

  Widget _buildDecisionPollSliver() {
    return SliverToBoxAdapter(
      child: StoryChoicePollWidget(
        storyId: widget.storyId,
        chapterId: widget.chapterId,
        isDark: _activeTheme == ReadingTheme.dark,
      ),
    );
  }
}

/// Friend selection bottom sheet for sharing stories via DM
class _StoryFriendSelectionSheet extends StatefulWidget {
  final String storyId;
  final String storyTitle;
  final String storyCover;
  final String storyAuthor;

  const _StoryFriendSelectionSheet({
    required this.storyId,
    required this.storyTitle,
    required this.storyCover,
    required this.storyAuthor,
  });

  @override
  State<_StoryFriendSelectionSheet> createState() =>
      _StoryFriendSelectionSheetState();
}

class _StoryFriendSelectionSheetState
    extends State<_StoryFriendSelectionSheet> {
  final String _currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = "";
  bool _isSending = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  String _getChatId(String user1, String user2) {
    List<String> ids = [user1, user2];
    ids.sort();
    return ids.join("_");
  }

  Future<void> _sendStoryToFriend(
      String targetUserId, String targetName, String? targetImg) async {
    if (_isSending) return;
    setState(() => _isSending = true);

    final l10n = AppLocalizations.of(context)!;
    final String chatId = _getChatId(_currentUserId, targetUserId);

    final myDoc = await FirebaseFirestore.instance
        .collection('users')
        .doc(_currentUserId)
        .get();
    final myName = myDoc.data()?['name'] ?? l10n.anonymous;
    final myImg = myDoc.data()?['profilePic'];

    final String content = '📖 ${widget.storyTitle}';

    final Map<String, dynamic> messageData = {
      'senderId': _currentUserId,
      'receiverId': targetUserId,
      'content': content,
      'type': 'story',
      'storyId': widget.storyId,
      'storyTitle': widget.storyTitle,
      'storyCover': widget.storyCover,
      'storyAuthor': widget.storyAuthor,
      'timestamp': FieldValue.serverTimestamp(),
      'isRead': false,
      'isDeleted': false,
    };

    final chatRef = FirebaseFirestore.instance.collection('chats').doc(chatId);

    await chatRef.set({
      'lastMessage': content,
      'lastMessageTimestamp': FieldValue.serverTimestamp(),
      'lastSenderId': _currentUserId,
      'participants': FieldValue.arrayUnion([_currentUserId, targetUserId]),
    }, SetOptions(merge: true));

    await chatRef.collection('messages').add(messageData);

    NotificationService.sendInAppNotification(
      targetUserId: targetUserId,
      title: myName,
      body: content,
      type: 'chat',
      senderName: myName,
      senderImg: myImg,
      relatedId: chatId,
    );

    if (mounted) {
      final l10n = AppLocalizations.of(context)!;
      Navigator.pop(context);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.sentTo(targetName))));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final keyboardPadding = MediaQuery.of(context).viewInsets.bottom;

    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.only(bottom: keyboardPadding),
          child: SizedBox(
            height: MediaQuery.of(context).size.height * 0.6,
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Column(
                    children: [
                      Container(
                        margin: const EdgeInsets.symmetric(vertical: 5),
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.grey[400],
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      Text(l10n.sendToFriend,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 18)),
                    ],
                  ),
                ),
                // Story preview
                Container(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.orange.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                    border:
                        Border.all(color: Colors.orange.withValues(alpha: 0.3)),
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: Image.network(
                          widget.storyCover,
                          width: 36,
                          height: 54,
                          fit: BoxFit.cover,
                          errorBuilder: (c, e, s) => Container(
                              width: 36, height: 54, color: Colors.grey),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(widget.storyTitle,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 13),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis),
                            Text(widget.storyAuthor,
                                style: const TextStyle(
                                    fontSize: 11, color: Colors.grey)),
                          ],
                        ),
                      ),
                      const Icon(Icons.auto_stories,
                          color: Colors.orange, size: 20),
                    ],
                  ),
                ),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (val) =>
                        setState(() => _searchQuery = val.toLowerCase()),
                    decoration: InputDecoration(
                      hintText: l10n.searchFriend,
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12)),
                      contentPadding: const EdgeInsets.symmetric(vertical: 0),
                    ),
                  ),
                ),
                Expanded(
                  child: StreamBuilder<QuerySnapshot>(
                    stream: FirebaseFirestore.instance
                        .collection('users')
                        .doc(_currentUserId)
                        .collection('following')
                        .limit(100)
                        .snapshots(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Padding(
                          padding: EdgeInsets.only(top: 12),
                          child: SearchResultSkeleton(count: 4),
                        );
                      }
                      if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                        return Center(child: Text(l10n.noResults));
                      }

                      final List<String> friendIds =
                          snapshot.data!.docs.map((doc) => doc.id).toList();

                      return ListView.builder(
                        itemCount: friendIds.length,
                        itemBuilder: (context, index) {
                          return FutureBuilder<DocumentSnapshot>(
                            future: FirebaseFirestore.instance
                                .collection('users')
                                .doc(friendIds[index])
                                .get(),
                            builder: (context, userSnap) {
                              if (!userSnap.hasData)
                                return const SizedBox.shrink();

                              final userData = userSnap.data!.data()
                                  as Map<String, dynamic>?;
                              if (userData == null)
                                return const SizedBox.shrink();

                              final String name = userData['name'] ?? "";
                              final String profilePic =
                                  userData['profilePic'] ?? "";

                              if (_searchQuery.isNotEmpty &&
                                  !name.toLowerCase().contains(_searchQuery)) {
                                return const SizedBox.shrink();
                              }

                              return ListTile(
                                leading: CircleAvatar(
                                    backgroundImage: NetworkImage(profilePic)),
                                title: Text(name),
                                trailing: ElevatedButton(
                                  onPressed: () => _sendStoryToFriend(
                                      friendIds[index], name, profilePic),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.orange,
                                    foregroundColor: Colors.white,
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(18)),
                                  ),
                                  child: Text(l10n.sendToFriend),
                                ),
                              );
                            },
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

extension Precision on double {
  double toPrecision(int n) => double.parse(toStringAsFixed(n));
}
