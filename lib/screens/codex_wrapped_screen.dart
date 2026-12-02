import 'dart:ui' as ui;
import 'dart:io';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:share_plus/share_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'package:confetti/confetti.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../services/wrapped_service.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/skeleton/skeleton_loaders.dart';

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
    final t = context.folio;
    if (_isLoading) {
      return Scaffold(
        backgroundColor: t.bgCanvas,
        body: const SafeArea(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: WrappedCardSkeleton(),
          ),
        ),
      );
    }
    if (_cards.isEmpty) {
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
              padding: const EdgeInsets.all(26),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const FolioMonoBadge(label: "CODEX WRAPPED"),
                  const SizedBox(height: 14),
                  Text(
                    l10n.wrappedNoData,
                    textAlign: TextAlign.center,
                    style: FolioTypography.display(color: t.inkPrimary, fontSize: 20),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.wrappedNoDataDesc,
                    textAlign: TextAlign.center,
                    style: FolioTypography.body(color: t.inkSecondary, fontSize: 14),
                  ),
                ],
              ),
            ),
          ),
        ),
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
        SafeArea(child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Row(children: [
            IconButton(icon: const Icon(Icons.close_rounded, color: Colors.white, size: 26), onPressed: () => Navigator.pop(context)),
            const Spacer(),
            Row(children: List.generate(_cards.length, (i) => AnimatedContainer(
              duration: const Duration(milliseconds: 260),
              margin: const EdgeInsets.symmetric(horizontal: 2),
              width: i == _currentPage ? 24 : 8, height: 4,
              decoration: BoxDecoration(color: i == _currentPage ? t.signalCoral : Colors.white24, borderRadius: BorderRadius.circular(2)),
            ))),
            const Spacer(),
            IconButton(icon: const Icon(Icons.share_rounded, color: Colors.white), onPressed: _share),
          ]),
        )),
        Align(alignment: Alignment.topCenter, child: ConfettiWidget(
          confettiController: _confetti, blastDirection: pi / 2,
          maxBlastForce: 5, minBlastForce: 2, emissionFrequency: 0.05,
          numberOfParticles: 20, gravity: 0.1, shouldLoop: false,
          colors: [t.signalCoral, t.petrolTeal, Colors.white, Colors.amberAccent],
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
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: colors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 56),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(card.emoji, style: const TextStyle(fontSize: 68)),
                const SizedBox(height: 28),
                Text(
                  card.title.toUpperCase(),
                  textAlign: TextAlign.center,
                  style: FolioTypography.mono(
                    color: Colors.white70,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.4,
                  ),
                ),
                const SizedBox(height: 20),
                AnimatedBuilder(
                  animation: _counterAnim,
                  builder: (ctx, _) {
                    final num = int.tryParse(card.value.replaceAll(RegExp(r'[^0-9]'), ''));
                    final display = num != null && num > 0
                        ? (num * _counterAnim.value).round().toString()
                        : card.value;
                    return Text(
                      display,
                      textAlign: TextAlign.center,
                      style: FolioTypography.display(
                        color: Colors.white,
                        fontSize: num != null ? 68 : 34,
                        letterSpacing: -1.5,
                      ),
                    );
                  },
                ),
                const SizedBox(height: 16),
                Text(
                  card.subtitle,
                  textAlign: TextAlign.center,
                  style: FolioTypography.body(color: Colors.white70, fontSize: 17, height: 1.4),
                ),
                const SizedBox(height: 54),
                FolioMonoBadge(
                  label: l10n.codexWrappedYear(_data?.year.toString() ?? ""),
                  backgroundColor: Colors.black38,
                  textColor: Colors.white70,
                  borderColor: Colors.white24,
                ),
              ],
            ),
          ),
        ),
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
      await SharePlus.instance.share(ShareParams(files: [XFile(file.path)], text: l10n.codexWrappedYearEmoji(_data?.year.toString() ?? "")));
    } catch (e) { debugPrint('Share error: $e'); }
  }
}
