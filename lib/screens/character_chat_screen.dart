import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../services/local_ai_service.dart';
import '../services/app_config_service.dart';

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
          final title = data['title'] ?? 'Bölüm';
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

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Row(
          children: [
            _buildCharacterAvatar(28),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.characterName,
                      style: GoogleFonts.merriweather(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white)),
                  Text(
                    _backendInfo.isNotEmpty
                        ? '⚡ ${AppLocalizations.of(context)!.appName} AI'
                        : AppLocalizations.of(context)!.codexPreparing,
                    style:
                        GoogleFonts.outfit(fontSize: 11, color: Colors.white70),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline, color: Colors.white70),
            onPressed: _showInfoDialog,
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: isDark
                ? [
                    const Color(0xFF0D0D1A),
                    const Color(0xFF1A1A2E),
                    const Color(0xFF16213E)
                  ]
                : [
                    const Color(0xFF2C3E50),
                    const Color(0xFF3498DB),
                    const Color(0xFF2980B9)
                  ],
          ),
        ),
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
    return SizedBox.expand(
      child: Center(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildCharacterAvatar(80),
                const SizedBox(height: 20),
                Text(widget.characterName,
                    style: GoogleFonts.merriweather(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white)),
                const SizedBox(height: 8),
                Text(l10n.codexToChatWith,
                    style: GoogleFonts.outfit(
                        color: Colors.white54, fontSize: 13)),
                const SizedBox(height: 32),

                // Main Download Card
                RepaintBoundary(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                      child: Container(
                        padding: const EdgeInsets.all(28),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(24),
                          border:
                              Border.all(color: Colors.white.withValues(alpha: 0.12)),
                        ),
                        child: Column(
                          children: [
                            Icon(
                              _isDownloading
                                  ? Icons.downloading_rounded
                                  : Icons.auto_awesome,
                              color: Colors.orangeAccent,
                              size: 56,
                            ),
                            const SizedBox(height: 20),
                            Text(
                              _isDownloading
                                  ? l10n.codexPreparing
                                  : l10n.codexActivate,
                              style: GoogleFonts.merriweather(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              _isDownloading
                                  ? l10n.codexLoadingInfo
                                  : l10n.codexFirstTimeInfo,
                              textAlign: TextAlign.center,
                              style: GoogleFonts.outfit(
                                  fontSize: 13.5,
                                  color: Colors.white70,
                                  height: 1.5),
                            ),
                            const SizedBox(height: 30),
                            if (_isDownloading) ...[
                              // Progress Section
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: LinearProgressIndicator(
                                  value: _downloadProgress >= 0
                                      ? _downloadProgress / 100.0
                                      : null,
                                  minHeight: 10,
                                  backgroundColor:
                                      Colors.white.withValues(alpha: 0.1),
                                  valueColor: const AlwaysStoppedAnimation(
                                      Colors.orangeAccent),
                                ),
                              ),
                              const SizedBox(height: 16),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    _downloadProgress >= 0
                                        ? '%$_downloadProgress'
                                        : '...',
                                    style: GoogleFonts.outfit(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.orangeAccent),
                                  ),
                                  Text(
                                    '~2.5 GB',
                                    style: GoogleFonts.outfit(
                                        fontSize: 13, color: Colors.white38),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 24),
                              // Cancel Button
                              SizedBox(
                                width: double.infinity,
                                height: 50,
                                child: OutlinedButton.icon(
                                  onPressed: _cancelDownload,
                                  icon: const Icon(Icons.stop_circle_outlined,
                                      size: 22),
                                  label: Text(l10n.stopDownload,
                                      style: GoogleFonts.outfit(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 15)),
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: Colors.redAccent,
                                    side: BorderSide(
                                        color:
                                            Colors.redAccent.withValues(alpha: 0.5)),
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 12),
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(16)),
                                  ),
                                ),
                              ),
                            ] else ...[
                              // Start Button
                              SizedBox(
                                width: double.infinity,
                                height: 56,
                                child: Container(
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      colors: [
                                        Color(0xFF7C3AED),
                                        Color(0xFF6D28D9)
                                      ],
                                    ),
                                    borderRadius: BorderRadius.circular(16),
                                    boxShadow: [
                                      BoxShadow(
                                        color:
                                            Colors.orange.withValues(alpha: 0.4),
                                        blurRadius: 16,
                                        offset: const Offset(0, 6),
                                      ),
                                    ],
                                  ),
                                  child: ElevatedButton.icon(
                                    onPressed: _startDownload,
                                    icon: const Icon(Icons.download_rounded,
                                        color: Colors.white),
                                    label: Text(l10n.codexActivate,
                                        style: GoogleFonts.outfit(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16)),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.transparent,
                                      shadowColor: Colors.transparent,
                                      foregroundColor: Colors.white,
                                      shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(16)),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 40),
                // Footer Details
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Column(
                    children: [
                      _infoRow(l10n.codexLabelEngine, 'Codex AI v1.0'),
                      _infoRow(
                          l10n.codexLabelPrivacy, l10n.codexStatusPrivacyInfo),
                      _infoRow(
                          l10n.codexLabelInternet, l10n.codexStatusNoInternet),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.auto_awesome,
                        size: 14,
                        color: Colors.orangeAccent.withValues(alpha: 0.6)),
                    const SizedBox(width: 8),
                    Text(l10n.poweredByCodex,
                        style: GoogleFonts.outfit(
                            fontSize: 12,
                            color: Colors.orangeAccent.withValues(alpha: 0.6),
                            fontWeight: FontWeight.w500)),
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
        backgroundColor: Colors.orange.withValues(alpha: 0.6),
        child: Text(
          widget.characterName.isNotEmpty
              ? widget.characterName[0].toUpperCase()
              : '?',
          style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: size * 0.4),
        ),
      );
    }

    return AnimatedBuilder(
      animation: _pulseController,
      builder: (context, child) {
        final glowOpacity = (0.2 + (_pulseController.value * 0.35)).clamp(0.0, 1.0);
        return Container(
          padding: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFFF9800).withValues(alpha: glowOpacity),
                blurRadius: 10 + (_pulseController.value * 6),
                spreadRadius: 1 + (_pulseController.value * 2),
              ),
            ],
          ),
          child: baseAvatar,
        );
      },
    );
  }

  Widget _buildMessageList() {
    if (_messages.isEmpty && _isLoading) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildCharacterAvatar(80),
            const SizedBox(height: 20),
            Text(widget.characterName,
                style: GoogleFonts.merriweather(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white)),
            const SizedBox(height: 12),
            Text(_statusText,
                style: GoogleFonts.outfit(color: Colors.white54, fontSize: 14)),
            const SizedBox(height: 20),
            const SizedBox(
                width: 36,
                height: 36,
                child: CircularProgressIndicator(
                    color: Colors.orangeAccent, strokeWidth: 3)),
          ],
        ),
      );
    }

    return RepaintBoundary(
      child: ListView.builder(
        controller: _scrollController,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A2E),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Colors.orange, Colors.orangeAccent],
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              child:
                  const Icon(Icons.auto_awesome, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 12),
            Text(AppLocalizations.of(context)!.aboutCodex,
                style: GoogleFonts.merriweather(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppLocalizations.of(context)!.codexDescription,
              style: GoogleFonts.outfit(
                  fontSize: 13, color: Colors.white70, height: 1.5),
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
            child: Text(AppLocalizations.of(context)!.ok,
                style: GoogleFonts.outfit(
                    color: Colors.orangeAccent,
                    fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: GoogleFonts.outfit(
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                  color: Colors.white)),
          Text(value,
              style: GoogleFonts.outfit(fontSize: 13, color: Colors.white54)),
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
    return RepaintBoundary(
      child: Padding(
        padding: const EdgeInsets.only(left: 24, bottom: 8),
        child: Align(
          alignment: Alignment.centerLeft,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: const Color(0xFF161826).withValues(alpha: 0.85),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: const Color(0xFFFF9800).withValues(alpha: 0.3),
                width: 1.0,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.25),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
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
                        color:
                            const Color(0xFFFF9800).withValues(alpha: alpha),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFFFF9800)
                                .withValues(alpha: alpha * 0.6),
                            blurRadius: 4,
                          ),
                        ],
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
    return RepaintBoundary(
      child: ClipRRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
          child: Container(
            padding: EdgeInsets.fromLTRB(
                16, 12, 16, MediaQuery.of(context).padding.bottom + 12),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.08),
              border:
                  Border(top: BorderSide(color: Colors.white.withValues(alpha: 0.1))),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    style:
                        GoogleFonts.outfit(color: Colors.white, fontSize: 15),
                    decoration: InputDecoration(
                      hintText: hintText,
                      hintStyle: GoogleFonts.outfit(
                          color: Colors.white38, fontSize: 14),
                      filled: true,
                      fillColor: Colors.white.withValues(alpha: 0.08),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 14),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    textInputAction: TextInputAction.send,
                    onSubmitted: (_) => onSend(),
                  ),
                ),
                const SizedBox(width: 10),
                GestureDetector(
                  onTap: onSend,
                  child: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Colors.orange, Colors.orangeAccent],
                      ),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.orange.withValues(alpha: 0.4),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Icon(Icons.send_rounded,
                        color: Colors.white, size: 22),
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
    if (isSystem) {
      return Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.orange.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.orange.withValues(alpha: 0.3)),
        ),
        child: Text(text,
            textAlign: TextAlign.center,
            style: GoogleFonts.outfit(
                fontSize: 13, color: Colors.orange.shade200)),
      );
    }

    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.78,
          // Limit height to prevent huge bubbles? No, text can be long.
        ),
        margin: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            if (!isUser) ...[
              _buildAvatar(30),
              const SizedBox(width: 8),
            ],
            Flexible(
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: isUser
                      ? Colors.orange.withValues(alpha: 0.5)
                      : Colors.white.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.only(
                    topLeft: const Radius.circular(18),
                    topRight: const Radius.circular(18),
                    bottomLeft: Radius.circular(isUser ? 18 : 4),
                    bottomRight: Radius.circular(isUser ? 4 : 18),
                  ),
                  border: Border.all(
                    color: isUser
                        ? Colors.orangeAccent.withValues(alpha: 0.3)
                        : Colors.white.withValues(alpha: 0.1),
                  ),
                ),
                child: Text(
                  text,
                  style: GoogleFonts.outfit(
                    fontSize: 14.5,
                    color: Colors.white.withValues(alpha: 0.92),
                    height: 1.4,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatar(double size) {
    if (characterImageUrl != null && characterImageUrl!.isNotEmpty) {
      return CircleAvatar(
        radius: size / 2,
        backgroundImage: CachedNetworkImageProvider(characterImageUrl!),
      );
    }
    return CircleAvatar(
      radius: size / 2,
      backgroundColor: Colors.orange.withValues(alpha: 0.6),
      child: Text(
        characterName != null && characterName!.isNotEmpty
            ? characterName![0].toUpperCase()
            : '?',
        style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: size * 0.4),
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
