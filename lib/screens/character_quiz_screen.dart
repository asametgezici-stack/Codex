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
import 'character_chat_screen.dart';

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
      final charSnap = await FirebaseFirestore.instance
          .collection('stories').doc(widget.storyId)
          .collection('characters').limit(10).get();

      if (charSnap.docs.isEmpty) {
        // Generate generic questions if no characters
        _characters = [{'name': 'Kahraman', 'role': 'protagonist', 'description': ''}];
      } else {
        _characters = charSnap.docs.map((d) => {'id': d.id, ...d.data()}).toList();
      }

      // Initialize scores
      for (var c in _characters) { _scores[c['name'] ?? 'Unknown'] = 0; }

      // Generate questions based on characters
      _questions = _generateQuestions();
      setState(() => _isLoading = false);
      _anim.forward();
    } catch (e) {
      debugPrint('Quiz load error: $e');
      setState(() => _isLoading = false);
    }
  }

  List<_QuizQuestion> _generateQuestions() {
    // 10 personality-based questions
    return [
      _QuizQuestion('Bir tehlikeyle karşılaştığında ilk tepkin ne olur?', [
        _QuizOption('Hemen harekete geçerim', {'cesaret': 3}),
        _QuizOption('Önce analiz ederim', {'zeka': 3}),
        _QuizOption('Başkalarını korumaya çalışırım', {'fedakarlik': 3}),
        _QuizOption('Durumu diplomatik çözmeye çalışırım', {'diplomasi': 3}),
      ]),
      _QuizQuestion('Seni en iyi tanımlayan özellik hangisi?', [
        _QuizOption('Kararlılık ve güç', {'cesaret': 3}),
        _QuizOption('Bilgelik ve strateji', {'zeka': 3}),
        _QuizOption('Empati ve şefkat', {'fedakarlik': 3}),
        _QuizOption('Karizmatik liderlik', {'diplomasi': 3}),
      ]),
      _QuizQuestion('Boş zamanlarında ne yaparsın?', [
        _QuizOption('Macera ve keşif', {'cesaret': 2, 'diplomasi': 1}),
        _QuizOption('Kitap okur, araştırma yaparım', {'zeka': 3}),
        _QuizOption('Arkadaşlarımla vakit geçiririm', {'fedakarlik': 2, 'diplomasi': 1}),
        _QuizOption('Stratejik oyunlar oynarım', {'zeka': 2, 'cesaret': 1}),
      ]),
      _QuizQuestion('Bir grupta hangi rolü üstlenirsin?', [
        _QuizOption('Lider — ben yönetirim', {'cesaret': 2, 'diplomasi': 1}),
        _QuizOption('Danışman — plan yaparım', {'zeka': 3}),
        _QuizOption('Arabulucu — herkes mutlu olsun', {'fedakarlik': 2, 'diplomasi': 1}),
        _QuizOption('Gizli güç — sessizce hallederim', {'cesaret': 1, 'zeka': 2}),
      ]),
      _QuizQuestion('Hayatta en önemli değerin?', [
        _QuizOption('Özgürlük', {'cesaret': 3}),
        _QuizOption('Bilgi', {'zeka': 3}),
        _QuizOption('Sevgi', {'fedakarlik': 3}),
        _QuizOption('Adalet', {'diplomasi': 3}),
      ]),
      _QuizQuestion('Zor bir karar vermek zorundasın. Ne yaparsın?', [
        _QuizOption('İçgüdüme güvenirim', {'cesaret': 3}),
        _QuizOption('Tüm verileri toplarım', {'zeka': 3}),
        _QuizOption('Kalbime danışırım', {'fedakarlik': 3}),
        _QuizOption('Güvendiğim insanlara sorarım', {'diplomasi': 3}),
      ]),
      _QuizQuestion('Savaşta hangi silahı seçersin?', [
        _QuizOption('Kılıç — doğrudan ve güçlü', {'cesaret': 3}),
        _QuizOption('Büyü — bilgi güçtür', {'zeka': 3}),
        _QuizOption('Kalkan — korurum', {'fedakarlik': 3}),
        _QuizOption('Kelimeler — diplomasi en iyi silahtır', {'diplomasi': 3}),
      ]),
      _QuizQuestion('Bir arkadaşın seni hayal kırıklığına uğrattı. Ne yaparsın?', [
        _QuizOption('Yüzleşirim, doğrudan konuşurum', {'cesaret': 2, 'diplomasi': 1}),
        _QuizOption('Durumu analiz edip neden anlamaya çalışırım', {'zeka': 3}),
        _QuizOption('Affederim, herkes hata yapar', {'fedakarlik': 3}),
        _QuizOption('Diplomatik bir şekilde çözüm bulurum', {'diplomasi': 3}),
      ]),
      _QuizQuestion('Rüyalarında ne görürsün?', [
        _QuizOption('Büyük savaşlar ve zaferler', {'cesaret': 3}),
        _QuizOption('Gizemli yerler ve bulmacalar', {'zeka': 3}),
        _QuizOption('Sevdiklerini ve huzuru', {'fedakarlik': 3}),
        _QuizOption('Kalabalıklara ilham verdiğini', {'diplomasi': 3}),
      ]),
      _QuizQuestion('Son soru: Senin hikâyen nasıl bitsin?', [
        _QuizOption('Efsane olarak hatırlanan bir kahramanla', {'cesaret': 3}),
        _QuizOption('Dünyayı değiştiren bir buluşla', {'zeka': 3}),
        _QuizOption('Sevdikleriyle huzurlu bir yaşamla', {'fedakarlik': 3}),
        _QuizOption('Barış getiren bir lider olarak', {'diplomasi': 3}),
      ]),
    ];
  }

  void _selectOption(_QuizOption option) {
    // Add trait scores
    option.traitScores.forEach((trait, score) {
      // Map traits to closest character based on role
      for (var c in _characters) {
        final role = (c['role'] ?? '').toString().toLowerCase();
        int bonus = 0;
        if (trait == 'cesaret' && (role.contains('warrior') || role.contains('protagonist') || role.contains('hero'))) bonus = score;
        if (trait == 'zeka' && (role.contains('mage') || role.contains('scholar') || role.contains('strategist'))) bonus = score;
        if (trait == 'fedakarlik' && (role.contains('healer') || role.contains('companion') || role.contains('friend'))) bonus = score;
        if (trait == 'diplomasi' && (role.contains('leader') || role.contains('king') || role.contains('queen'))) bonus = score;
        // Default: distribute evenly with some randomness
        if (bonus == 0) bonus = (score * 0.5).round();
        _scores[c['name'] ?? 'Unknown'] = (_scores[c['name'] ?? 'Unknown'] ?? 0) + bonus;
      }
    });

    if (_currentQ < _questions.length - 1) {
      _anim.reset();
      setState(() => _currentQ++);
      _anim.forward();
    } else {
      // Find winner
      String winner = _characters.first['name'] ?? 'Kahraman';
      int maxScore = 0;
      _scores.forEach((name, score) {
        if (score > maxScore) { maxScore = score; winner = name; }
      });
      _resultChar = _characters.firstWhere((c) => c['name'] == winner, orElse: () => _characters.first);
      setState(() => _showResult = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        backgroundColor: Color(0xFF0D0D1A),
        body: Center(child: CircularProgressIndicator(color: Colors.orange)),
      );
    }
    if (_showResult) return _buildResultScreen();
    return _buildQuestionScreen();
  }

  Widget _buildQuestionScreen() {
    final q = _questions[_currentQ];
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D1A),
      appBar: AppBar(
        backgroundColor: Colors.transparent, elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text('${_currentQ + 1} / ${_questions.length}', style: GoogleFonts.outfit(color: Colors.white54, fontSize: 14)),
        centerTitle: true,
      ),
      body: SafeArea(child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(children: [
          // Progress bar
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: (_currentQ + 1) / _questions.length,
              minHeight: 5,
              backgroundColor: Colors.white12,
              valueColor: const AlwaysStoppedAnimation(Colors.orange),
            ),
          ),
          const SizedBox(height: 40),
          // Question
          FadeTransition(opacity: _anim, child: Text(
            q.question,
            textAlign: TextAlign.center,
            style: GoogleFonts.merriweather(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold, height: 1.4),
          )),
          const SizedBox(height: 40),
          // Options
          ...q.options.asMap().entries.map((e) {
            final delay = e.key * 100;
            return TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.0, end: 1.0),
              duration: Duration(milliseconds: 400 + delay),
              builder: (ctx, val, child) => Opacity(opacity: val, child: Transform.translate(offset: Offset(0, 20 * (1 - val)), child: child)),
              child: Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Material(
                  color: Colors.white.withValues(alpha: 0.06),
                  borderRadius: BorderRadius.circular(16),
                  child: InkWell(
                    onTap: () => _selectOption(e.value),
                    borderRadius: BorderRadius.circular(16),
                    hoverColor: Colors.orange.withValues(alpha: 0.1),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
                      ),
                      child: Text(e.value.text, style: GoogleFonts.outfit(color: Colors.white, fontSize: 16)),
                    ),
                  ),
                ),
              ),
            );
          }),
        ]),
      )),
    );
  }

  Widget _buildResultScreen() {
      final l10n = AppLocalizations.of(context)!;
    final char = _resultChar!;
    final name = char['name'] ?? 'Bilinmeyen';
    final desc = char['description'] ?? '';
    final imageUrl = char['imageUrl'] as String?;

    return Scaffold(
      backgroundColor: const Color(0xFF0D0D1A),
      body: SafeArea(child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(children: [
          const SizedBox(height: 20),
          Text(l10n.quizYouAre, style: GoogleFonts.outfit(color: Colors.white54, fontSize: 18)),
          const SizedBox(height: 16),
          // Result card
          RepaintBoundary(
            key: _resultKey,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF241914), Color(0xFF14131D)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: Colors.orange.withValues(alpha: 0.35), width: 1.5),
                boxShadow: [
                  BoxShadow(
                    color: Colors.orange.withValues(alpha: 0.15),
                    blurRadius: 28,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Column(children: [
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.orange, width: 2.5),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.orange.withValues(alpha: 0.3),
                        blurRadius: 16,
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.all(4),
                  child: imageUrl != null && imageUrl.isNotEmpty
                      ? CircleAvatar(radius: 48, backgroundImage: CachedNetworkImageProvider(imageUrl))
                      : CircleAvatar(
                          radius: 48,
                          backgroundColor: Colors.white24,
                          child: Text(name[0], style: GoogleFonts.merriweather(fontSize: 34, color: Colors.white, fontWeight: FontWeight.bold)),
                        ),
                ),
                const SizedBox(height: 20),
                Text(name, textAlign: TextAlign.center, style: GoogleFonts.merriweather(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text(widget.storyTitle, style: GoogleFonts.outfit(color: Colors.orange.shade300, fontSize: 14, fontWeight: FontWeight.w600)),
                if (desc.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  Text(desc, textAlign: TextAlign.center, maxLines: 4, overflow: TextOverflow.ellipsis, style: GoogleFonts.outfit(color: Colors.white70, fontSize: 13, height: 1.5)),
                ],
                const SizedBox(height: 20),
                Text(l10n.appName.toUpperCase(), style: GoogleFonts.outfit(color: Colors.white38, fontSize: 12, letterSpacing: 2, fontWeight: FontWeight.bold)),
              ]),
            ),
          ),
          const SizedBox(height: 24),
          // Action buttons
          Row(children: [
            Expanded(child: ElevatedButton.icon(
              onPressed: _shareResult,
              icon: const Icon(Icons.share_rounded, size: 18),
              label: Text(l10n.sharePost),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                elevation: 0,
              ),
            )),
            const SizedBox(width: 12),
            Expanded(child: OutlinedButton.icon(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => CharacterChatScreen(
                  storyId: widget.storyId, storyTitle: widget.storyTitle,
                  characterName: name, characterDescription: desc, characterImageUrl: imageUrl,
                )));
              },
              icon: const Icon(Icons.chat_bubble_outline_rounded, size: 18),
              label: Text(l10n.sohbetEt),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.orange,
                side: const BorderSide(color: Colors.orange),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
            )),
          ]),
          const SizedBox(height: 16),
          TextButton(onPressed: () => Navigator.pop(context), child: Text(l10n.focusModeClose, style: GoogleFonts.outfit(color: Colors.white54))),
        ]),
      )),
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
  _QuizOption(this.text, this.traitScores);
}
