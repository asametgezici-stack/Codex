import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../services/local_ai_service.dart';
import '../services/app_config_service.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';

class CharacterChatScreen extends StatefulWidget {
  final String storyId;
  final String storyTitle;
  final String characterName;
  final String characterDescription;
  final String? characterImageUrl;
  final String? storySummary;

  const CharacterChatScreen({
    super.key,
    required this.storyId,
    required this.storyTitle,
    required this.characterName,
    required this.characterDescription,
    this.characterImageUrl,
    this.storySummary,
  });

  @override
  State<CharacterChatScreen> createState() => _CharacterChatScreenState();
}

class _CharacterChatScreenState extends State<CharacterChatScreen>
    with TickerProviderStateMixin {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<_ChatMessage> _messages = [];
  bool _isLoading = false;
  String _backendInfo = '';
  late AnimationController _pulseController;

  // Download state
  bool _isDownloading = false;
  bool _needsDownload = false;
  int _downloadProgress = 0;
  String _statusText = '';
  Timer? _progressTimer;
  Timer? _responseTimeoutTimer;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);

    // Use post frame callback to safely access inherited widgets (localizations)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _checkAndInit();
    });

    // Listen to AI Stream
    _aiStreamSubscription = LocalAiService.instance.aiStream.listen(
      _handleAiStreamEvent,
      onError: (e) {
        if (!mounted) return;
        _responseTimeoutTimer?.cancel();
        setState(() {
          _isLoading = false;
          if (_messages.isNotEmpty && !_messages.last.isUser && _messages.last.text.isEmpty) {
            _messages.removeLast();
          }
          _messages.add(_ChatMessage(
              text: "AI Bağlantı Hatası: $e", isUser: false, isSystem: true));
        });
        _scrollToBottom();
      },
    );
  }

  StreamSubscription? _aiStreamSubscription;

  void _handleAiStreamEvent(dynamic event) {
    if (!mounted) return;

    final status = event['status'];
    final text = event['text'] ?? '';

    setState(() {
      if (status == 'start') {
        // AI started generating — add empty bubble
        _isLoading = true;
        _messages.add(_ChatMessage(text: "", isUser: false));
        _scrollToBottom();
      } else if (status == 'chunk') {
        _responseTimeoutTimer?.cancel();
        // Append text to the last message
        if (_messages.isNotEmpty && !_messages.last.isUser) {
          final last = _messages.last;
          final newText = last.text + text;
          _messages.removeLast();
          _messages.add(_ChatMessage(text: newText, isUser: false));
          _scrollToBottom();
        }
      } else if (status == 'done') {
        _responseTimeoutTimer?.cancel();
        _isLoading = false;
        if (_messages.isNotEmpty && !_messages.last.isUser && _messages.last.text.isEmpty) {
          _messages.removeLast();
          _messages.add(_ChatMessage(text: "...", isUser: false));
        }
        _scrollToBottom();
      } else if (status == 'error') {
        _responseTimeoutTimer?.cancel();
        _isLoading = false;
        final errorMsg = event['error']?.toString() ?? 'Model yanıt veremedi.';
        if (_messages.isNotEmpty && !_messages.last.isUser && _messages.last.text.isEmpty) {
          _messages.removeLast();
        }
        _messages.add(_ChatMessage(
            text: "Hata: $errorMsg", isUser: false, isSystem: true));
        _scrollToBottom();
      }
    });
  }

  Future<void> _checkAndInit() async {
    final l10n = AppLocalizations.of(context)!;

    if (!AppConfig.isCodexAiEnabled) {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _statusText = '';
        });
        _addSystemMessage(
            "Bu özellik şu an yönetici tarafından devre dışı bırakılmıştır.");
      }
      return;
    }

    setState(() {
        final l10n = AppLocalizations.of(context)!;
      _isLoading = true;
      _statusText = l10n.codexStatusCheckingDevice;
    });

    try {
      final ai = LocalAiService.instance;

      // Step 1: Check device capability (with timeout)
      bool available = false;
      try {
        available = await ai
            .checkAvailability()
            .timeout(const Duration(seconds: 5), onTimeout: () => false);
      } catch (_) {
        available = false;
      }

      if (!available) {
        if (mounted) {
          setState(() {
            _isLoading = false;
            _needsDownload = true; // Yine de indirme kartını göster
            _backendInfo = 'MediaPipe';
          });
        }
        return;
      }

      // Step 2: Check if model is downloaded
      setState(() => _statusText = l10n.codexStatusCheckingModel);
      bool downloaded = false;
      try {
        downloaded = await ai
            .isModelDownloaded()
            .timeout(const Duration(seconds: 3), onTimeout: () => false);
      } catch (_) {
        downloaded = false;
      }

      if (!downloaded) {
        // Step 2.5: If not downloaded, check if it's currently being downloaded in background
        final isDownloading = await ai.isDownloading();
        if (isDownloading && mounted) {
          _attachToOngoingDownload();
          return;
        }

        if (mounted) {
          setState(() {
            _isLoading = false;
            _needsDownload = true;
          });
        }
        return;
      }

      // Step 3: Model exists → initialize
      final proceed = await _showRequirementsWarning();
      if (proceed) {
        await _initializeAndStart();
      } else {
        if (mounted) {
          setState(() {
            _isLoading = false;
            _statusText = '';
          });
          _addSystemMessage("Daha sonra tekrar görüşmek üzere! 👋");
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _needsDownload = true;
        });
      }
    }
  }

  void _attachToOngoingDownload() {
    setState(() {
      _isLoading = false;
      _isDownloading = true;
      _needsDownload = true;
      _downloadProgress = LocalAiService.instance.downloadProgressNotifier.value;
    });

    _startDownloadWatchers();
  }

  Future<void> _startDownload() async {
    final ai = LocalAiService.instance;
    if (ai.isDownloadingNotifier.value) {
      _attachToOngoingDownload();
      return;
    }

    final proceed = await _showRequirementsWarning();
    if (!proceed) return;

    setState(() {
      _isLoading = false;
      _isDownloading = true;
      _needsDownload = true;
      _downloadProgress = 0;
    });

    _startDownloadWatchers();

    final success = await ai.startBackgroundDownload();
    if (!mounted) return;

    if (success) {
      setState(() {
        _isDownloading = false;
        _needsDownload = false;
        _downloadProgress = 100;
      });
      await _initializeAndStart();
    } else {
      setState(() {
        _isDownloading = false;
        _downloadProgress = -1;
        _needsDownload = true;
      });
      final l10n = AppLocalizations.of(context)!;
      final err = ai.downloadErrorNotifier.value;
      _addSystemMessage(
          "${l10n.codexModelNotReady} ${err != null ? '\n\n($err)' : '(İndirme başarısız oldu)'}");
    }
  }

  void _startDownloadWatchers() {
    _progressTimer?.cancel();
    _progressTimer = Timer.periodic(const Duration(milliseconds: 800), (_) async {
      if (!mounted) return;
      final ai = LocalAiService.instance;
      final p = ai.downloadProgressNotifier.value;
      final isStill = ai.isDownloadingNotifier.value;

      if (_downloadProgress != p || _isDownloading != isStill) {
        setState(() {
          _downloadProgress = p;
          _isDownloading = isStill;
        });
      }

      if (!isStill && p >= 100) {
        _progressTimer?.cancel();
        setState(() {
          _needsDownload = false;
        });
        _initializeAndStart();
      }
    });
  }

  Future<void> _cancelDownload() async {
    _progressTimer?.cancel();
    await LocalAiService.instance.cancelDownload();
    if (mounted) {
      setState(() {
        _isDownloading = false;
        _needsDownload = true;
        _downloadProgress = 0;
      });
    }
  }

  Future<bool> _showRequirementsWarning() async {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return await showDialog<bool>(
          context: context,
          barrierDismissible: false,
          builder: (ctx) => AlertDialog(
            backgroundColor: isDark ? const Color(0xFF1A1A2E) : Colors.white,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            title: Text(l10n.aiRequirementTitle,
                style: GoogleFonts.merriweather(
                    fontWeight: FontWeight.bold, color: Colors.orange)),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.aiRequirementBody,
                    style: GoogleFonts.outfit(fontSize: 14)),
                const SizedBox(height: 12),
                Text(l10n.aiMinRam,
                    style: GoogleFonts.outfit(
                        fontSize: 13, fontWeight: FontWeight.w600)),
                Text(l10n.aiGpuRequired,
                    style: GoogleFonts.outfit(
                        fontSize: 13, fontWeight: FontWeight.w600)),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.red.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(l10n.aiWarningRisk,
                      style: GoogleFonts.outfit(
                          fontSize: 12,
                          color: Colors.redAccent,
                          fontWeight: FontWeight.w500)),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: Text(l10n.cancel,
                    style: const TextStyle(color: Colors.grey)),
              ),
              ElevatedButton(
                onPressed: () => Navigator.pop(ctx, true),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                child: Text(l10n.startAiChat,
                    style: const TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ) ??
        false;
  }

  Future<void> _initializeAndStart() async {
    if (!mounted) return;

    final l10n = AppLocalizations.of(context);
    final currentLang = l10n?.localeName ??
        View.of(context).platformDispatcher.locale.languageCode;

    setState(() {
      _isLoading = true;
      _statusText = l10n?.codexPreparing ?? 'Hazırlanıyor...';
    });

    final ai = LocalAiService.instance;

    try {
      debugPrint('🤖 Starting AI Initialization...');
      final initialized = await ai
          .initializeModel()
          .timeout(const Duration(seconds: 40), onTimeout: () => false);

      if (!initialized) {
        debugPrint('⚠️ Model initialization returned false');
        if (mounted) {
          setState(() {
            _isLoading = false;
            _needsDownload = true;
          });
          final notReadyMsg = l10n?.codexModelNotReady ?? 'Model henüz hazır değil';
          _addSystemMessage('$notReadyMsg (Motor başlatılamadı)');
        }
        return;
      }

      // ── Fetch FULL story context from Firestore ──
      debugPrint('🤖 Fetching story context...');
      if (mounted) {
        setState(() => _statusText = l10n?.codexStatusLoadingContext ?? 'Evren bilgisi yükleniyor...');
      }
      final storyContext = await _fetchFullStoryContext();

      debugPrint('🤖 Starting Character Session...');
      if (mounted) {
        setState(() => _statusText = l10n?.codexStatusStartingSession ?? 'Oturum başlatılıyor...');
      }

      final started = await ai
          .startCharacterSession(
            characterName: widget.characterName,
            characterDescription: widget.characterDescription,
            storyTitle: widget.storyTitle,
            storySummary: widget.storySummary,
            chaptersContext: storyContext['chapters'],
            glossaryContext: storyContext['glossary'],
            characterAnalysis: storyContext['characterAnalysis'],
            deviceLanguage: currentLang,
          )
          .timeout(const Duration(seconds: 15), onTimeout: () => false);

      final info = await ai.getModelInfo();
      final modelName = info['model'] as String? ?? 'Codex AI';

      if (mounted) {
        setState(() {
          _isLoading = false;
          _needsDownload = !started;
          _backendInfo = modelName;
        });

        if (started) {
          debugPrint('✅ AI Session started successfully');
          _addCharacterMessage(l10n?.initialMatchMessage ?? 'Merhaba!');
        } else {
          debugPrint('⚠️ AI Session failed to start');
          _addSystemMessage(
              "Sohbet motoru başlatılamadı. Lütfen uygulamayı kapatıp açarak tekrar deneyin.");
        }
      }
    } catch (e) {
      debugPrint('❌ Initialization error: $e');
      if (mounted) {
        setState(() {
          _isLoading = false;
          _needsDownload = true;
        });
        _addSystemMessage("Başlatma hatası: $e");
      }
    }
  }

  /// Fetches ALL chapters, characters, and glossary from Firestore
  /// to give the AI deep knowledge of the entire story world.
  Future<Map<String, String>> _fetchFullStoryContext() async {
    final db = FirebaseFirestore.instance;
    final storyRef = db.collection('stories').doc(widget.storyId);
    final result = <String, String>{
      'chapters': '',
      'glossary': '',
      'characterAnalysis': '',
    };

    try {
      // 1. Fetch recent chapters (latest 2 chapters, concise snippet)
      final chapSnap = await storyRef
          .collection('chapters')
          .orderBy('publishedDate')
          .get()
          .timeout(const Duration(seconds: 8));

      if (chapSnap.docs.isNotEmpty) {
        final sb = StringBuffer();
        final docs = chapSnap.docs.length > 2
            ? chapSnap.docs.sublist(chapSnap.docs.length - 2)
            : chapSnap.docs;
        for (int i = 0; i < docs.length; i++) {
          final data = docs[i].data();
          final title = data['title'] ?? (mounted ? AppLocalizations.of(context)?.chapter : null) ?? 'Chapter';
          final content = (data['content'] ?? '') as String;
          final trimmedContent = content.length > 350
              ? '${content.substring(0, 350)}...'
              : content;
          sb.writeln('=== $title ===');
          sb.writeln(trimmedContent);
          sb.writeln();
        }
        result['chapters'] = sb.toString();
      }

      // 2. Fetch characters subcollection
      final charSnap = await storyRef
          .collection('characters')
          .get()
          .timeout(const Duration(seconds: 5));

      if (charSnap.docs.isNotEmpty) {
        final selectedChar = charSnap.docs
            .where((d) => d.data()['name'] == widget.characterName)
            .firstOrNull;
        if (selectedChar != null) {
          final d = selectedChar.data();
          final desc = (d['description'] ?? '').toString();
          final traits = (d['traits'] ?? '').toString();
          result['characterAnalysis'] = '''
Karakter: ${d['name']}
Özet: ${desc.length > 150 ? desc.substring(0, 150) : desc}
Özellikler: ${traits.length > 150 ? traits.substring(0, 150) : traits}
''';
        }
      }

      // 3. Fetch glossary for world-building context (max 5 terms)
      final glossarySnap = await storyRef
          .collection('glossary')
          .get()
          .timeout(const Duration(seconds: 5));

      if (glossarySnap.docs.isNotEmpty) {
        final sb = StringBuffer();
        final docs = glossarySnap.docs.take(5);
        for (final doc in docs) {
          final data = doc.data();
          final term = data['term'] ?? '';
          final def = (data['definition'] ?? '').toString();
          final shortDef = def.length > 60 ? def.substring(0, 60) : def;
          sb.writeln('• $term: $shortDef');
        }
        result['glossary'] = sb.toString();
      }
    } catch (e) {
      debugPrint('⚠️ Story context fetch error: $e');
    }

    return result;
  }

  void _addCharacterMessage(String text) {
    setState(() => _messages.add(_ChatMessage(text: text, isUser: false)));
    _scrollToBottom();
  }

  void _addSystemMessage(String text) {
    setState(() =>
        _messages.add(_ChatMessage(text: text, isUser: false, isSystem: true)));
    _scrollToBottom();
  }

  Future<void> _sendMessage() async {
    final l10n = AppLocalizations.of(context)!;
    final text = _controller.text.trim();
    if (text.isEmpty || _isLoading) return;

    _controller.clear();
    setState(() {
      _messages.add(_ChatMessage(text: text, isUser: true));
      _isLoading = true;
    });
    _scrollToBottom();

    // Safety fallback: if model doesn't respond in 25 seconds, unlock the chat
    _responseTimeoutTimer?.cancel();
    _responseTimeoutTimer = Timer(const Duration(seconds: 25), () {
      if (mounted && _isLoading) {
        setState(() {
          _isLoading = false;
          if (_messages.isNotEmpty && !_messages.last.isUser && _messages.last.text.isEmpty) {
            _messages.removeLast();
          }
          _messages.add(_ChatMessage(
              text: "Cevap zaman aşımına uğradı. Lütfen tekrar deneyin.",
              isUser: false,
              isSystem: true));
        });
        _scrollToBottom();
      }
    });

    try {
      // Trigger stream generation
      await LocalAiService.instance.sendMessageStream(text);
      // We don't wait for response here; the stream listener handles it.
    } catch (e) {
      _responseTimeoutTimer?.cancel();
      if (mounted) {
        setState(() {
          _isLoading = false;
          _messages.add(_ChatMessage(
              text: l10n.hataOlustu(e.toString()), isUser: false, isSystem: true));
        });
      }
    }
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _aiStreamSubscription?.cancel();
    _progressTimer?.cancel();
    _responseTimeoutTimer?.cancel();
    LocalAiService.instance.endSession();
    _controller.dispose();
    _scrollController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final t = context.folio;

    return Scaffold(
      backgroundColor: t.bgCanvas,
      appBar: AppBar(
        backgroundColor: t.bgCanvas,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leadingWidth: 58,
        leading: Center(
          child: Padding(
            padding: const EdgeInsets.only(left: 10),
            child: FolioIconButton(
              icon: Icons.arrow_back_rounded,
              onPressed: () => Navigator.pop(context),
              size: 38,
              backgroundColor: t.surfaceCard,
              iconColor: t.inkPrimary,
            ),
          ),
        ),
        titleSpacing: 6,
        title: Row(
          children: [
            _buildCharacterAvatar(32),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.characterName,
                    style: FolioTypography.display(
                      fontSize: 16,
                      color: t.inkPrimary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    _backendInfo.isNotEmpty
                        ? 'LIVE // ${AppLocalizations.of(context)!.appName.toUpperCase()} AI'
                        : AppLocalizations.of(context)!.codexPreparing.toUpperCase(),
                    style: FolioTypography.mono(
                      fontSize: 10,
                      color: t.signalCoral,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: FolioIconButton(
              icon: Icons.info_outline_rounded,
              onPressed: _showInfoDialog,
              size: 38,
              backgroundColor: t.surfaceCard,
              iconColor: t.inkPrimary,
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: FolioMetrics.hairline, color: t.borderSubtle),
        ),
      ),
      body: Container(
        color: t.bgCanvas,
        child: _isLoading && _messages.isEmpty
            ? _buildMessageList()
            : SafeArea(
                child: Column(
                  children: [
                    Expanded(
                      child: _needsDownload
                          ? _buildDownloadView()
                          : _buildMessageList(),
                    ),
                    if (_isLoading && _messages.isNotEmpty && !_needsDownload)
                      TypingIndicator(animation: _pulseController),
                    if (!_needsDownload)
                      ChatInputBar(
                        controller: _controller,
                        onSend: _sendMessage,
                        hintText: AppLocalizations.of(context)!
                            .codexChatHint(widget.characterName),
                        isDark: isDark,
                      ),
                  ],
                ),
              ),
      ),
    );
  }

  // ─── Download View ───

  Widget _buildDownloadView() {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    return SizedBox.expand(
      child: Center(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildCharacterAvatar(78),
                const SizedBox(height: 18),
                Text(
                  widget.characterName,
                  style: FolioTypography.display(
                    fontSize: 26,
                    color: t.inkPrimary,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 6),
                Text(
                  l10n.codexToChatWith,
                  style: FolioTypography.body(
                    fontSize: 13,
                    color: t.inkSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),

                FolioBentoCard(
                  borderRadius: FolioMetrics.outerRadius,
                  padding: const EdgeInsets.all(24),
                  backgroundColor: t.surfaceCard,
                  borderColor: t.borderSubtle,
                  child: Column(
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: t.signalCoral.withValues(alpha: 0.14),
                          borderRadius:
                              BorderRadius.circular(FolioMetrics.midRadius),
                        ),
                        child: Icon(
                          _isDownloading
                              ? Icons.downloading_rounded
                              : Icons.auto_awesome_rounded,
                          color: t.signalCoral,
                          size: 30,
                        ),
                      ),
                      const SizedBox(height: 18),
                      Text(
                        _isDownloading
                            ? l10n.codexPreparing
                            : l10n.codexActivate,
                        style: FolioTypography.display(
                          fontSize: 19,
                          color: t.inkPrimary,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        _isDownloading
                            ? l10n.codexLoadingInfo
                            : l10n.codexFirstTimeInfo,
                        textAlign: TextAlign.center,
                        style: FolioTypography.body(
                          color: t.inkSecondary,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 24),
                      if (_isDownloading) ...[
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: _downloadProgress >= 0
                                ? _downloadProgress / 100.0
                                : null,
                            minHeight: 8,
                            backgroundColor: t.surfaceElevated,
                            valueColor: AlwaysStoppedAnimation(t.signalCoral),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              _downloadProgress >= 0
                                  ? '%$_downloadProgress'
                                  : '...',
                              style: FolioTypography.mono(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: t.signalCoral,
                              ),
                            ),
                            Text(
                              '~2.5 GB',
                              style: FolioTypography.mono(color: t.inkMuted),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        FolioTactileButton(
                          label: l10n.stopDownload,
                          leadingIcon: Icons.stop_circle_outlined,
                          variant: FolioButtonVariant.outlineHairline,
                          expanded: true,
                          onPressed: _cancelDownload,
                        ),
                      ] else
                        FolioTactileButton(
                          label: l10n.codexActivate,
                          leadingIcon: Icons.download_rounded,
                          variant: FolioButtonVariant.primaryCoral,
                          expanded: true,
                          trailingArrow: true,
                          onPressed: _startDownload,
                        ),
                    ],
                  ),
                ),

                const SizedBox(height: 28),
                FolioBentoCard(
                  borderRadius: FolioMetrics.midRadius,
                  padding: const EdgeInsets.all(14),
                  backgroundColor: t.surfaceCard,
                  borderColor: t.borderSubtle,
                  child: Column(
                    children: [
                      _infoRow(l10n.codexLabelEngine, 'Codex AI v1.0'),
                      _infoRow(l10n.codexLabelPrivacy,
                          l10n.codexStatusPrivacyInfo),
                      _infoRow(l10n.codexLabelInternet,
                          l10n.codexStatusNoInternet),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.auto_awesome, size: 14, color: t.signalCoral),
                    const SizedBox(width: 8),
                    Text(
                      l10n.poweredByCodex,
                      style: FolioTypography.mono(color: t.inkMuted),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ─── Chat UI ───

  Widget _buildCharacterAvatar(double size) {
    final t = context.folio;
    Widget baseAvatar;
    if (widget.characterImageUrl != null &&
        widget.characterImageUrl!.isNotEmpty) {
      baseAvatar = CircleAvatar(
        radius: size / 2,
        backgroundImage: CachedNetworkImageProvider(widget.characterImageUrl!),
      );
    } else {
      baseAvatar = CircleAvatar(
        radius: size / 2,
        backgroundColor: t.signalCoral.withValues(alpha: 0.16),
        child: Text(
          widget.characterName.isNotEmpty
              ? widget.characterName[0].toUpperCase()
              : '?',
          style: FolioTypography.display(
            color: t.signalCoral,
            fontSize: size * 0.42,
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: _isLoading ? t.signalCoral : t.borderSubtle,
          width: 1.5,
        ),
      ),
      child: baseAvatar,
    );
  }

  Widget _buildMessageList() {
    final t = context.folio;
    if (_messages.isEmpty && _isLoading) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildCharacterAvatar(78),
            const SizedBox(height: 18),
            Text(
              widget.characterName,
              style: FolioTypography.display(fontSize: 24, color: t.inkPrimary),
            ),
            const SizedBox(height: 10),
            Text(
              _statusText,
              style: FolioTypography.body(color: t.inkSecondary),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: 32,
              height: 32,
              child: CircularProgressIndicator(
                color: t.signalCoral,
                strokeWidth: 2.5,
              ),
            ),
          ],
        ),
      );
    }

    return RepaintBoundary(
      child: ListView.builder(
        controller: _scrollController,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        itemCount: _messages.length,
        addAutomaticKeepAlives: false,
        addRepaintBoundaries: true,
        itemBuilder: (context, index) {
          final msg = _messages[index];
          return MessageBubble(
            text: msg.text,
            isUser: msg.isUser,
            isSystem: msg.isSystem,
            characterName: widget.characterName,
            characterImageUrl: widget.characterImageUrl,
          );
        },
      ),
    );
  }

  void _showInfoDialog() {
    final t = context.folio;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: t.surfaceCard,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
          side: BorderSide(
              color: t.borderSubtle, width: FolioMetrics.hairline),
        ),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: t.signalCoral,
                borderRadius: BorderRadius.circular(FolioMetrics.innerRadius),
              ),
              child: const Icon(Icons.auto_awesome_rounded,
                  color: Colors.white, size: 18),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                AppLocalizations.of(context)!.aboutCodex,
                style: FolioTypography.display(fontSize: 17, color: t.inkPrimary),
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppLocalizations.of(context)!.codexDescription,
              style: FolioTypography.body(
                color: t.inkSecondary,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 16),
            _infoRow(AppLocalizations.of(context)!.codexLabelEngine,
                'Codex AI v1.0'),
            _infoRow(AppLocalizations.of(context)!.codexLabelPrivacy,
                AppLocalizations.of(context)!.codexStatusPrivacyInfo),
            _infoRow(AppLocalizations.of(context)!.codexLabelInternet,
                AppLocalizations.of(context)!.codexStatusNoInternet),
            _infoRow(AppLocalizations.of(context)!.codexLabelChat,
                AppLocalizations.of(context)!.codexStatusUnlimitedChat),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(
              AppLocalizations.of(context)!.ok,
              style: FolioTypography.body(
                fontWeight: FontWeight.w700,
                color: t.signalCoral,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    final t = context.folio;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: FolioTypography.body(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: t.inkPrimary,
            ),
          ),
          Text(
            value,
            style: FolioTypography.mono(color: t.inkSecondary),
          ),
        ],
      ),
    );
  }
}

class TypingIndicator extends StatelessWidget {
  final Animation<double> animation;

  const TypingIndicator({super.key, required this.animation});

  @override
  Widget build(BuildContext context) {
    final t = context.folio;
    return RepaintBoundary(
      child: Padding(
        padding: const EdgeInsets.only(left: 18, bottom: 8),
        child: Align(
          alignment: Alignment.centerLeft,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: t.surfaceCard,
              borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
              border: Border.all(
                color: t.borderSubtle,
                width: FolioMetrics.hairline,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(3, (i) {
                return AnimatedBuilder(
                  animation: animation,
                  builder: (context, _) {
                    final delay = i * 0.25;
                    final progress =
                        ((animation.value - delay) % 1.0 + 1.0) % 1.0;
                    final alpha = 0.25 + (progress * 0.75);
                    return Container(
                      width: 7,
                      height: 7,
                      margin: EdgeInsets.only(left: i > 0 ? 5 : 0),
                      decoration: BoxDecoration(
                        color: t.signalCoral.withValues(alpha: alpha),
                        shape: BoxShape.circle,
                      ),
                    );
                  },
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}

class ChatInputBar extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onSend;
  final String hintText;
  final bool isDark;

  const ChatInputBar({
    super.key,
    required this.controller,
    required this.onSend,
    required this.hintText,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.folio;
    return Container(
      padding: EdgeInsets.fromLTRB(
          16, 10, 16, MediaQuery.of(context).padding.bottom + 10),
      decoration: BoxDecoration(
        color: t.surfaceCard,
        border: Border(
          top: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              style: FolioTypography.body(fontSize: 15, color: t.inkPrimary),
              decoration: InputDecoration(
                hintText: hintText,
                hintStyle: FolioTypography.body(color: t.inkMuted),
                filled: true,
                fillColor: t.bgCanvas,
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                  borderSide: BorderSide(
                      color: t.borderSubtle, width: FolioMetrics.hairline),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                  borderSide: BorderSide(
                      color: t.borderSubtle, width: FolioMetrics.hairline),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                  borderSide: BorderSide(color: t.signalCoral, width: 1.4),
                ),
              ),
              textInputAction: TextInputAction.send,
              onSubmitted: (_) => onSend(),
            ),
          ),
          const SizedBox(width: 8),
          FolioIconButton(
            icon: Icons.send_rounded,
            onPressed: onSend,
            size: 46,
            backgroundColor: t.signalCoral,
            iconColor: Colors.white,
          ),
        ],
      ),
    );
  }
}

class MessageBubble extends StatelessWidget {
  final String text;
  final bool isUser;
  final bool isSystem;
  final String? characterName;
  final String? characterImageUrl;

  const MessageBubble({
    super.key,
    required this.text,
    required this.isUser,
    this.isSystem = false,
    this.characterName,
    this.characterImageUrl,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.folio;

    if (isSystem) {
      return Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: t.signalCoral.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
          border: Border.all(
            color: t.signalCoral.withValues(alpha: 0.35),
            width: FolioMetrics.hairline,
          ),
        ),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: FolioTypography.body(fontSize: 12.5, color: t.inkPrimary),
        ),
      );
    }

    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.78,
        ),
        margin: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            if (!isUser) ...[
              _buildAvatar(30, t),
              const SizedBox(width: 8),
            ],
            Flexible(
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 15, vertical: 11),
                decoration: BoxDecoration(
                  color: isUser ? t.contrastBlock : t.surfaceCard,
                  borderRadius: BorderRadius.only(
                    topLeft: const Radius.circular(FolioMetrics.midRadius),
                    topRight: const Radius.circular(FolioMetrics.midRadius),
                    bottomLeft: Radius.circular(
                        isUser ? FolioMetrics.midRadius : FolioMetrics.innerRadius),
                    bottomRight: Radius.circular(
                        isUser ? FolioMetrics.innerRadius : FolioMetrics.midRadius),
                  ),
                  border: Border.all(
                    color: isUser ? t.contrastBlock : t.borderSubtle,
                    width: FolioMetrics.hairline,
                  ),
                ),
                child: Text(
                  text,
                  style: FolioTypography.body(
                    fontSize: 14.5,
                    color: isUser ? t.contrastInk : t.inkPrimary,
                    height: 1.45,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatar(double size, FolioTokens t) {
    if (characterImageUrl != null && characterImageUrl!.isNotEmpty) {
      return CircleAvatar(
        radius: size / 2,
        backgroundImage: CachedNetworkImageProvider(characterImageUrl!),
      );
    }
    return CircleAvatar(
      radius: size / 2,
      backgroundColor: t.signalCoral.withValues(alpha: 0.16),
      child: Text(
        characterName != null && characterName!.isNotEmpty
            ? characterName![0].toUpperCase()
            : '?',
        style: FolioTypography.mono(
          color: t.signalCoral,
          fontWeight: FontWeight.w700,
          fontSize: size * 0.4,
        ),
      ),
    );
  }
}

class _ChatMessage {
  final String text;
  final bool isUser;
  final bool isSystem;
  final DateTime time;

  _ChatMessage({
    required this.text,
    required this.isUser,
    this.isSystem = false,
  }) : time = DateTime.now();
}
