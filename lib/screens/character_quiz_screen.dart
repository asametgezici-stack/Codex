import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'dart:ui' as ui;
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:share_plus/share_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/skeleton/skeleton_loaders.dart';

class CharacterQuizScreen extends StatefulWidget {
  final String storyId;
  final String storyTitle;
  const CharacterQuizScreen({super.key, required this.storyId, required this.storyTitle});
  @override
  State<CharacterQuizScreen> createState() => _CharacterQuizScreenState();
}

class _CharacterQuizScreenState extends State<CharacterQuizScreen> with SingleTickerProviderStateMixin {
  List<Map<String, dynamic>> _characters = [];
  List<_QuizQuestion> _questions = [];
  final Map<String, int> _scores = {};
  final List<String> _answerHistory = [];
  int _currentQ = 0;
  bool _isLoading = true;
  bool _showResult = false;
  Map<String, dynamic>? _resultChar;
  late AnimationController _anim;
  final GlobalKey _resultKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _anim = AnimationController(vsync: this, duration: const Duration(milliseconds: 600));
    _loadQuiz();
  }

  @override
  void dispose() { _anim.dispose(); super.dispose(); }

  Future<void> _loadQuiz() async {
    try {
      final storySnap = await FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .get();
      final storyData = storySnap.data() ?? <String, dynamic>{};
      final rawQuiz = storyData['characterQuiz'] is Map
          ? Map<String, dynamic>.from(storyData['characterQuiz'] as Map)
          : null;

      if (rawQuiz == null || rawQuiz['enabled'] != true) {
        if (mounted) {
          setState(() {
            _characters = [];
            _questions = [];
            _isLoading = false;
          });
        }
        return;
      }

      // Enrich quiz characters with image/bio from stories/{id}/characters if available
      final charSnap = await FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .collection('characters')
          .limit(20)
          .get();
      final subById = <String, Map<String, dynamic>>{};
      final subByName = <String, Map<String, dynamic>>{};
      for (final d in charSnap.docs) {
        final m = {'id': d.id, ...d.data()};
        subById[d.id] = m;
        final n = (d.data()['name'] ?? '').toString().trim().toLowerCase();
        if (n.isNotEmpty) subByName[n] = m;
      }

      final parsedChars = <Map<String, dynamic>>[];
      final rawQuizChars = rawQuiz['characters'] as List?;
      if (rawQuizChars != null) {
        for (var i = 0; i < rawQuizChars.length; i++) {
          final item = rawQuizChars[i];
          if (item is! Map) continue;
          final cMap = Map<String, dynamic>.from(item);
          final id = (cMap['id'] ?? 'char_$i').toString();
          final name = (cMap['name'] ?? '').toString().trim();
          if (name.isEmpty) continue;
          final worldMatch =
              subById[id] ?? subByName[name.toLowerCase()];
          final desc = (cMap['description'] ?? '').toString().trim().isNotEmpty
              ? cMap['description'].toString().trim()
              : (worldMatch?['bio'] ?? worldMatch?['description'] ?? '')
                  .toString()
                  .trim();
          final imageUrl =
              (cMap['imageUrl'] ?? '').toString().trim().isNotEmpty
                  ? cMap['imageUrl'].toString().trim()
                  : (worldMatch?['imageUrl'] ?? '').toString().trim();
          parsedChars.add({
            'id': id,
            'name': name,
            'role': (cMap['role'] ?? worldMatch?['role'] ?? '').toString(),
            'description': desc,
            if (imageUrl.isNotEmpty) 'imageUrl': imageUrl,
          });
        }
      }

      if (parsedChars.isEmpty) {
        parsedChars.addAll(
          charSnap.docs.map((d) => {'id': d.id, ...d.data()}),
        );
      }

      final parsedQuestions = <_QuizQuestion>[];
      final rawQuestions = rawQuiz['questions'] as List? ?? const [];
      for (final qItem in rawQuestions) {
        if (qItem is! Map) continue;
        final qMap = Map<String, dynamic>.from(qItem);
        final stem = (qMap['question'] ?? qMap['stem'] ?? '').toString().trim();
        if (stem.isEmpty) continue;
        final rawOpts = qMap['options'] as List? ?? const [];
        final opts = <_QuizOption>[];
        for (final oItem in rawOpts) {
          if (oItem is! Map) continue;
          final oMap = Map<String, dynamic>.from(oItem);
          final text = (oMap['text'] ?? '').toString().trim();
          if (text.isEmpty) continue;
          opts.add(_QuizOption(
            text,
            const {},
            characterId: oMap['characterId']?.toString(),
            characterName: oMap['characterName']?.toString(),
          ));
        }
        if (opts.length >= 2) {
          parsedQuestions.add(_QuizQuestion(stem, opts));
        }
      }

      _characters = parsedChars;
      _questions = parsedQuestions;
      _scores.clear();
      for (final c in _characters) {
        final key = (c['id'] ?? c['name'] ?? 'Unknown').toString();
        _scores[key] = 0;
      }

      if (!mounted) return;
      setState(() => _isLoading = false);
      if (_questions.isNotEmpty) _anim.forward();
    } catch (e) {
      debugPrint('Quiz load error: $e');
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  void _selectOption(_QuizOption option) {
    if (_characters.isEmpty) return;

    // Score directly to the author-assigned character
    Map<String, dynamic>? targetChar;
    if (option.characterId != null && option.characterId!.isNotEmpty) {
      for (final c in _characters) {
        if (c['id']?.toString() == option.characterId) {
          targetChar = c;
          break;
        }
      }
    }
    if (targetChar == null &&
        option.characterName != null &&
        option.characterName!.trim().isNotEmpty) {
      final needle = option.characterName!.trim().toLowerCase();
      for (final c in _characters) {
        if ((c['name'] ?? '').toString().trim().toLowerCase() == needle) {
          targetChar = c;
          break;
        }
      }
    }
    targetChar ??= _characters.first;

    final scoreKey =
        (targetChar['id'] ?? targetChar['name'] ?? 'Unknown').toString();
    _scores[scoreKey] = (_scores[scoreKey] ?? 0) + 1;
    _answerHistory.add(scoreKey);

    if (_currentQ < _questions.length - 1) {
      _anim.reset();
      setState(() => _currentQ++);
      _anim.forward();
    } else {
      Map<String, dynamic> winner = _characters.first;
      int maxScore = -1;
      for (final c in _characters) {
        final k = (c['id'] ?? c['name'] ?? 'Unknown').toString();
        final s = _scores[k] ?? 0;
        if (s > maxScore) {
          maxScore = s;
          winner = c;
        }
      }
      _resultChar = winner;
      setState(() => _showResult = true);
    }
  }

  void _goPreviousQuestion() {
    if (_currentQ <= 0 || _answerHistory.isEmpty) return;
    final lastKey = _answerHistory.removeLast();
    final cur = _scores[lastKey] ?? 0;
    _scores[lastKey] = cur > 0 ? cur - 1 : 0;
    _anim.reset();
    setState(() => _currentQ--);
    _anim.forward();
  }

  void _retakeQuiz() {
    _answerHistory.clear();
    _scores.clear();
    for (final c in _characters) {
      final key = (c['id'] ?? c['name'] ?? 'Unknown').toString();
      _scores[key] = 0;
    }
    _anim.reset();
    setState(() {
      _currentQ = 0;
      _showResult = false;
      _resultChar = null;
    });
    _anim.forward();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.folio;
    if (_isLoading) {
      return Scaffold(
        backgroundColor: t.bgCanvas,
        body: const SingleChildScrollView(child: SearchResultSkeleton(count: 4)),
      );
    }
    if (_characters.isEmpty || _questions.isEmpty) {
      final l10n = AppLocalizations.of(context)!;
      return Scaffold(
        backgroundColor: t.bgCanvas,
        appBar: AppBar(
          backgroundColor: t.bgCanvas,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          leadingWidth: 64,
          leading: Padding(
            padding: const EdgeInsets.only(left: 12),
            child: Center(
              child: FolioIconButton(
                icon: Icons.arrow_back_rounded,
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ),
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: FolioBentoCard(
              padding: const EdgeInsets.all(28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 58,
                    height: 58,
                    decoration: BoxDecoration(
                      color: t.signalCoral.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: t.signalCoral.withValues(alpha: 0.25)),
                    ),
                    child: Icon(Icons.quiz_outlined, size: 28, color: t.signalCoral),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    l10n.quizNotOpenYet,
                    textAlign: TextAlign.center,
                    style: FolioTypography.body(color: t.inkSecondary, fontSize: 15),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }
    if (_showResult) return _buildResultScreen();
    return _buildQuestionScreen();
  }

  Widget _buildQuestionScreen() {
    final q = _questions[_currentQ];
    final t = context.folio;
    return Scaffold(
      backgroundColor: t.bgCanvas,
      appBar: AppBar(
        backgroundColor: t.bgCanvas,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        toolbarHeight: 62,
        leadingWidth: 64,
        leading: Padding(
          padding: const EdgeInsets.only(left: 12),
          child: Center(
            child: FolioIconButton(
              icon: Icons.arrow_back_rounded,
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ),
        title: FolioMonoBadge(
          label: '${_currentQ + 1} / ${_questions.length}',
          backgroundColor: t.contrastBlock,
          textColor: t.contrastInk,
          borderColor: t.contrastBlock,
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 32),
          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: (_currentQ + 1) / _questions.length,
                  minHeight: 6,
                  backgroundColor: t.surfaceElevated,
                  valueColor: AlwaysStoppedAnimation(t.signalCoral),
                ),
              ),
              const SizedBox(height: 30),
              FadeTransition(
                opacity: _anim,
                child: FolioBentoCard(
                  padding: const EdgeInsets.all(22),
                  child: Text(
                    q.question,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.merriweather(
                      color: t.inkPrimary,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      height: 1.45,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              ...q.options.asMap().entries.map((e) {
                final delay = e.key * 80;
                return TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0.0, end: 1.0),
                  duration: Duration(milliseconds: 360 + delay),
                  builder: (ctx, val, child) => Opacity(
                    opacity: val,
                    child: Transform.translate(
                      offset: Offset(0, 16 * (1 - val)),
                      child: child,
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: FolioBentoCard(
                      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
                      borderRadius: FolioMetrics.midRadius,
                      onTap: () => _selectOption(e.value),
                      child: Row(
                        children: [
                          FolioMonoBadge(
                            label: "${e.key + 1}",
                            backgroundColor: t.surfaceElevated,
                            textColor: t.signalCoral,
                            borderColor: t.borderSubtle,
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Text(
                              e.value.text,
                              style: FolioTypography.body(
                                color: t.inkPrimary,
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          Icon(Icons.arrow_forward_rounded, size: 16, color: t.inkMuted),
                        ],
                      ),
                    ),
                  ),
                );
              }),
              if (_currentQ > 0) ...[
                const SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton.icon(
                    onPressed: _goPreviousQuestion,
                    icon: Icon(Icons.arrow_back_rounded, size: 16, color: t.inkSecondary),
                    label: Text(
                      AppLocalizations.of(context)!.quizPreviousQuestion,
                      style: FolioTypography.body(
                        color: t.inkSecondary,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildResultScreen() {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final char = _resultChar!;
    final name = (char['name'] ?? '').toString().trim().isNotEmpty
        ? char['name'].toString().trim()
        : l10n.statusUnknown;
    final role = (char['role'] ?? '').toString().trim();
    final desc = (char['description'] ?? '').toString().trim();
    final imageUrl = char['imageUrl'] as String?;

    final totalAnswers = _answerHistory.isNotEmpty
        ? _answerHistory.length
        : _questions.length;
    final breakdown = _characters.map((c) {
      final k = (c['id'] ?? c['name'] ?? 'Unknown').toString();
      final s = _scores[k] ?? 0;
      final pct = totalAnswers > 0 ? ((s / totalAnswers) * 100).round() : 0;
      return (
        id: k,
        name: (c['name'] ?? '?').toString(),
        pct: pct,
        score: s,
      );
    }).toList()
      ..sort((a, b) => b.score.compareTo(a.score));

    return Scaffold(
      backgroundColor: t.bgCanvas,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
          child: Column(
            children: [
              Row(
                children: [
                  FolioIconButton(
                    icon: Icons.close_rounded,
                    onPressed: () => Navigator.pop(context),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Center(
                      child: FolioMonoBadge(
                        label: folioUpper(context, widget.storyTitle),
                      ),
                    ),
                  ),
                  const SizedBox(width: 44),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                l10n.quizYouAre,
                style: FolioTypography.body(color: t.inkSecondary, fontSize: 16),
              ),
              const SizedBox(height: 14),
              RepaintBoundary(
                key: _resultKey,
                child: FolioBentoCard(
                  backgroundColor: t.contrastBlock,
                  borderColor: t.signalCoral,
                  padding: const EdgeInsets.all(28),
                  child: Column(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: t.signalCoral, width: 2.5),
                        ),
                        padding: const EdgeInsets.all(4),
                        child: imageUrl != null && imageUrl.isNotEmpty
                            ? CircleAvatar(
                                radius: 46,
                                backgroundImage: CachedNetworkImageProvider(imageUrl),
                              )
                            : CircleAvatar(
                                radius: 46,
                                backgroundColor: t.contrastInk.withValues(alpha: 0.14),
                                child: Text(
                                  name.isNotEmpty ? name[0].toUpperCase() : '?',
                                  style: GoogleFonts.merriweather(
                                    fontSize: 34,
                                    color: t.contrastInk,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                      ),
                      const SizedBox(height: 18),
                      Text(
                        name,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.merriweather(
                          color: t.contrastInk,
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (role.isNotEmpty) ...[
                        const SizedBox(height: 6),
                        Text(
                          role,
                          textAlign: TextAlign.center,
                          style: FolioTypography.mono(
                            color: t.signalCoral,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                      const SizedBox(height: 8),
                      FolioMonoBadge(
                        label: widget.storyTitle,
                        backgroundColor: t.signalCoral,
                        textColor: Colors.white,
                        borderColor: t.signalCoral,
                      ),
                      if (desc.isNotEmpty) ...[
                        const SizedBox(height: 16),
                        Text(
                          desc,
                          textAlign: TextAlign.center,
                          maxLines: 4,
                          overflow: TextOverflow.ellipsis,
                          style: FolioTypography.body(
                            color: t.contrastInk.withValues(alpha: 0.78),
                            fontSize: 13.5,
                            height: 1.5,
                          ),
                        ),
                      ],
                      const SizedBox(height: 20),
                      Text(
                        folioUpper(context, l10n.appName),
                        style: FolioTypography.mono(
                          color: t.contrastInk.withValues(alpha: 0.45),
                          fontSize: 11,
                          letterSpacing: 2,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (breakdown.length > 1) ...[
                const SizedBox(height: 18),
                FolioBentoCard(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.quizMatchBreakdownUpper,
                        style: FolioTypography.mono(
                          color: t.inkMuted,
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.8,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ...breakdown.take(5).map((item) {
                        final isWinner = item.id ==
                            (char['id'] ?? char['name'] ?? 'Unknown').toString();
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      item.name,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: FolioTypography.body(
                                        color: isWinner ? t.signalCoral : t.inkPrimary,
                                        fontSize: 13.5,
                                        fontWeight: isWinner
                                            ? FontWeight.w800
                                            : FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    '%${item.pct}',
                                    style: FolioTypography.mono(
                                      color: isWinner ? t.signalCoral : t.inkSecondary,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 5),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(4),
                                child: LinearProgressIndicator(
                                  value: (item.pct / 100).clamp(0.0, 1.0),
                                  minHeight: 6,
                                  backgroundColor: t.surfaceElevated,
                                  valueColor: AlwaysStoppedAnimation(
                                    isWinner ? t.signalCoral : t.petrolTeal,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 22),
              FolioTactileButton(
                label: l10n.sharePost,
                leadingIcon: Icons.share_rounded,
                expanded: true,
                onPressed: _shareResult,
              ),
              const SizedBox(height: 10),
              FolioTactileButton(
                label: l10n.webRetakeQuiz,
                leadingIcon: Icons.refresh_rounded,
                variant: FolioButtonVariant.outlineHairline,
                expanded: true,
                onPressed: _retakeQuiz,
              ),
              const SizedBox(height: 10),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(
                  l10n.focusModeClose,
                  style: FolioTypography.body(color: t.inkSecondary, fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _shareResult() async {
      final l10n = AppLocalizations.of(context)!;
    try {
      final boundary = _resultKey.currentContext?.findRenderObject() as RenderRepaintBoundary?;
      if (boundary == null) return;
      final image = await boundary.toImage(pixelRatio: 3.0);
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      if (byteData == null) return;
      final dir = await getTemporaryDirectory();
      final file = File('${dir.path}/codex_quiz_${DateTime.now().millisecondsSinceEpoch}.png');
      await file.writeAsBytes(byteData.buffer.asUint8List());
      await SharePlus.instance.share(ShareParams(files: [XFile(file.path)], text: l10n.benCharacterName(_resultChar?['name'] ?? '', '#Codex')));
    } catch (e) { debugPrint('Share error: $e'); }
  }
}

class _QuizQuestion {
  final String question;
  final List<_QuizOption> options;
  _QuizQuestion(this.question, this.options);
}

class _QuizOption {
  final String text;
  final Map<String, int> traitScores;
  final String? characterId;
  final String? characterName;
  _QuizOption(
    this.text,
    this.traitScores, {
    this.characterId,
    this.characterName,
  });
}
