import 'dart:ui' as ui;
import 'dart:io';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:share_plus/share_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'package:confetti/confetti.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../services/wrapped_service.dart';

class CodexWrappedScreen extends StatefulWidget {
  const CodexWrappedScreen({super.key});
  @override
  State<CodexWrappedScreen> createState() => _CodexWrappedScreenState();
}

class _CodexWrappedScreenState extends State<CodexWrappedScreen> with TickerProviderStateMixin {
  AppLocalizations get l10n => AppLocalizations.of(context)!;

  final PageController _pageController = PageController();
  final ConfettiController _confetti = ConfettiController(duration: const Duration(seconds: 3));
  final GlobalKey _cardKey = GlobalKey();

  WrappedData? _data;
  List<WrappedCard> _cards = [];
  bool _isLoading = true;
  int _currentPage = 0;
  late AnimationController _counterAnim;

  @override
  void initState() {
    super.initState();
    _counterAnim = AnimationController(vsync: this, duration: const Duration(milliseconds: 1500));
    _loadData();
  }

  Future<void> _loadData() async {
    final data = await WrappedService().generateWrapped();
    if (!mounted) return;
    setState(() { _data = data; _cards = data?.toCards(AppLocalizations.of(context)!) ?? []; _isLoading = false; });
    _counterAnim.forward();
    Future.delayed(const Duration(milliseconds: 500), () { if (mounted) _confetti.play(); });
  }

  @override
  void dispose() {
    _pageController.dispose();
    _confetti.dispose();
    _counterAnim.dispose();
    super.dispose();
  }

  Color _hex(String h) {
    h = h.replaceFirst('#', '');
    return Color(int.parse('FF$h', radix: 16));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (_isLoading) {
        final l10n = AppLocalizations.of(context)!;
      return Scaffold(backgroundColor: const Color(0xFF0D0D1A), body: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [const CircularProgressIndicator(color: Colors.orangeAccent), const SizedBox(height: 16), Text(l10n.wrappedLoading, style: GoogleFonts.outfit(color: Colors.white54, fontSize: 14))])));
    }
    if (_cards.isEmpty) {
        final l10n = AppLocalizations.of(context)!;
      return Scaffold(
        backgroundColor: const Color(0xFF0D0D1A),
        appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0, iconTheme: const IconThemeData(color: Colors.white)),
        body: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [Text(l10n.wrappedNoData, style: GoogleFonts.outfit(color: Colors.white, fontSize: 20)), const SizedBox(height: 8), Text(l10n.wrappedNoDataDesc, style: GoogleFonts.outfit(color: Colors.white54, fontSize: 14))])),
      );
    }

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(children: [
        PageView.builder(
          controller: _pageController,
          itemCount: _cards.length,
          onPageChanged: (i) {
            setState(() => _currentPage = i);
            _counterAnim.reset(); _counterAnim.forward();
            if (i == _cards.length - 1) _confetti.play();
          },
          itemBuilder: (ctx, i) => _buildCard(_cards[i], i),
        ),
        // Top bar
        SafeArea(child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(children: [
            IconButton(icon: const Icon(Icons.close, color: Colors.white, size: 28), onPressed: () => Navigator.pop(context)),
            const Spacer(),
            Row(children: List.generate(_cards.length, (i) => AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 2),
              width: i == _currentPage ? 24 : 8, height: 4,
              decoration: BoxDecoration(color: i == _currentPage ? Colors.white : Colors.white24, borderRadius: BorderRadius.circular(2)),
            ))),
            const Spacer(),
            IconButton(icon: const Icon(Icons.share_rounded, color: Colors.white), onPressed: _share),
          ]),
        )),
        // Confetti
        Align(alignment: Alignment.topCenter, child: ConfettiWidget(
          confettiController: _confetti, blastDirection: pi / 2,
          maxBlastForce: 5, minBlastForce: 2, emissionFrequency: 0.05,
          numberOfParticles: 20, gravity: 0.1, shouldLoop: false,
          colors: const [Colors.orangeAccent, Colors.pinkAccent, Colors.orangeAccent, Colors.cyanAccent],
        )),
      ]),
    );
  }

  Widget _buildCard(WrappedCard card, int index) {
      final l10n = AppLocalizations.of(context)!;
    final colors = card.gradient.map(_hex).toList();
    if (colors.length < 2) colors.add(colors.first);

    return RepaintBoundary(
      key: index == _currentPage ? _cardKey : null,
      child: Container(
        decoration: BoxDecoration(gradient: LinearGradient(colors: colors, begin: Alignment.topLeft, end: Alignment.bottomRight)),
        child: SafeArea(child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 60),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Text(card.emoji, style: const TextStyle(fontSize: 72)),
            const SizedBox(height: 32),
            Text(card.title, textAlign: TextAlign.center, style: GoogleFonts.outfit(color: Colors.white70, fontSize: 18, fontWeight: FontWeight.w500, letterSpacing: 1)),
            const SizedBox(height: 20),
            AnimatedBuilder(animation: _counterAnim, builder: (ctx, _) {
              final num = int.tryParse(card.value.replaceAll(RegExp(r'[^0-9]'), ''));
              final display = num != null && num > 0 ? (num * _counterAnim.value).round().toString() : card.value;
              return Text(display, textAlign: TextAlign.center, style: GoogleFonts.outfit(color: Colors.white, fontSize: num != null ? 72 : 36, fontWeight: FontWeight.w900));
            }),
            const SizedBox(height: 16),
            Text(card.subtitle, textAlign: TextAlign.center, style: GoogleFonts.outfit(color: Colors.white70, fontSize: 18)),
            const SizedBox(height: 60),
            Opacity(opacity: 0.4, child: Text(l10n.codexWrappedYear(_data?.year?.toString() ?? ""), style: GoogleFonts.outfit(color: Colors.white54, fontSize: 12, letterSpacing: 1))),
          ]),
        )),
      ),
    );
  }

  Future<void> _share() async {
      final l10n = AppLocalizations.of(context)!;
    try {
      final boundary = _cardKey.currentContext?.findRenderObject() as RenderRepaintBoundary?;
      if (boundary == null) return;
      final image = await boundary.toImage(pixelRatio: 3.0);
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      if (byteData == null) return;
      final dir = await getTemporaryDirectory();
      final file = File('${dir.path}/codex_wrapped_${DateTime.now().millisecondsSinceEpoch}.png');
      await file.writeAsBytes(byteData.buffer.asUint8List());
      await SharePlus.instance.share(ShareParams(files: [XFile(file.path)], text: l10n.codexWrappedYearEmoji(_data?.year?.toString() ?? "")));
    } catch (e) { debugPrint('Share error: $e'); }
  }
}
