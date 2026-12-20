import 'dart:io';
import 'dart:ui' as ui;

import 'package:cloud_functions/cloud_functions.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:confetti/confetti.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../theme/mobile_folio_theme.dart';
import '../widgets/common/codex_cached_image.dart';
import '../widgets/mobile/folio_bento.dart';

/// Nocturnal Literary Codex Wrapped V2 (1-Read Server Snapshot · Monthly + Annual)
class CodexWrappedScreen extends StatefulWidget {
  final int? year;
  const CodexWrappedScreen({super.key, this.year});

  @override
  State<CodexWrappedScreen> createState() => _CodexWrappedScreenState();
}

class _CodexWrappedScreenState extends State<CodexWrappedScreen> {
  final PageController _pageCtrl = PageController();
  final GlobalKey _captureKey = GlobalKey();
  late final ConfettiController _confetti;

  bool _loading = true;
  bool _monthlyMode = false;
  bool _sharing = false;
  bool _bonusClaimed = false;
  int _currentPage = 0;
  Map<String, dynamic>? _data;

  String get _periodKey {
    final now = DateTime.now();
    final y = widget.year ?? now.year;
    if (_monthlyMode) {
      return '$y-${now.month.toString().padLeft(2, '0')}';
    }
    return '$y';
  }

  @override
  void initState() {
    super.initState();
    _confetti = ConfettiController(duration: const Duration(seconds: 2));
    _loadWrapped();
  }

  @override
  void dispose() {
    _pageCtrl.dispose();
    _confetti.dispose();
    super.dispose();
  }

  Future<void> _loadWrapped({bool forceRefresh = false}) async {
    if (mounted) setState(() => _loading = true);
    try {
      final res = await FirebaseFunctions.instanceFor(region: 'us-central1')
          .httpsCallable('getOrBuildWrappedSnapshot')
          .call({'periodKey': _periodKey, 'forceRefresh': forceRefresh});
      final raw = (res.data as Map?)?['wrapped'];
      if (mounted) {
        setState(() {
          _data = raw is Map ? Map<String, dynamic>.from(raw) : null;
          _currentPage = 0;
          _loading = false;
        });
        if (_pageCtrl.hasClients) _pageCtrl.jumpToPage(0);
        if (_hasMeaningfulActivity) _confetti.play();
      }
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  bool get _hasMeaningfulActivity {
    final d = _data;
    if (d == null) return false;
    return ((d['storiesRead'] as num?)?.toInt() ?? 0) > 0 ||
        ((d['wordsRead'] as num?)?.toInt() ?? 0) > 0 ||
        ((d['wordsWritten'] as num?)?.toInt() ?? 0) > 0 ||
        ((d['totalReadMinutes'] as num?)?.toInt() ?? 0) > 0;
  }

  String _formatDuration(int totalMinutes, AppLocalizations l10n) {
    if (totalMinutes < 60) return '$totalMinutes ${l10n.ecoV2WrappedMinUnit}';
    final h = totalMinutes ~/ 60;
    final m = totalMinutes % 60;
    if (m == 0) return '$h ${l10n.ecoV2WrappedHourUnit}';
    return '$h ${l10n.ecoV2WrappedHourUnit} $m ${l10n.ecoV2WrappedMinUnit}';
  }

  String _archetypeLabel(String key, AppLocalizations l10n) {
    switch (key) {
      case 'architect':
        return l10n.ecoV2WrappedArchArchitect;
      case 'flame_keeper':
        return l10n.ecoV2WrappedArchFlameKeeper;
      case 'marathoner':
        return l10n.ecoV2WrappedArchMarathoner;
      case 'polymath':
        return l10n.ecoV2WrappedArchPolymath;
      case 'night_owl':
        return l10n.ecoV2WrappedArchNightOwl;
      default:
        return l10n.ecoV2WrappedArchExplorer;
    }
  }

  Future<void> _shareAndClaimBonus() async {
    if (_sharing || kIsWeb) return;
    setState(() => _sharing = true);
    final l10n = AppLocalizations.of(context)!;
    try {
      final boundary = _captureKey.currentContext?.findRenderObject()
          as RenderRepaintBoundary?;
      if (boundary != null) {
        final image = await boundary.toImage(pixelRatio: 2.5);
        final byteData =
            await image.toByteData(format: ui.ImageByteFormat.png);
        if (byteData != null) {
          final dir = await getTemporaryDirectory();
          final file = File('${dir.path}/codex_wrapped_$_periodKey.png');
          await file.writeAsBytes(byteData.buffer.asUint8List());
          await SharePlus.instance.share(
            ShareParams(
              files: [XFile(file.path)],
              text: 'Codex Wrapped $_periodKey #CodexStories',
            ),
          );
          file.delete().catchError((_) => file);
        }
      }

      // Claim one-time +5 Bonus Coins reward if eligible
      if (!_bonusClaimed) {
        try {
          final res = await FirebaseFunctions.instanceFor(region: 'us-central1')
              .httpsCallable('claimGrowthReward')
              .call({'kind': 'wrapped_share', 'periodKey': _periodKey});
          final data = res.data as Map?;
          if (mounted) {
            setState(() => _bonusClaimed = true);
            if (data?['alreadyClaimed'] != true &&
                ((data?['bonusCoinsAwarded'] as num?)?.toInt() ?? 0) > 0) {
              _confetti.play();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(l10n.ecoV2WrappedShareBonusClaimed),
                  backgroundColor: Colors.green,
                ),
              );
            }
          }
        } catch (_) {}
      }
    } finally {
      if (mounted) setState(() => _sharing = false);
    }
  }

  List<_WrappedSlide> _buildSlides(AppLocalizations l10n) {
    final d = _data ?? const {};
    final storiesRead = (d['storiesRead'] as num?)?.toInt() ?? 0;
    final chaptersRead = (d['chaptersRead'] as num?)?.toInt() ?? 0;
    final wordsRead = (d['wordsRead'] as num?)?.toInt() ?? 0;
    final wordsWritten = (d['wordsWritten'] as num?)?.toInt() ?? 0;
    final totalMin = (d['totalReadMinutes'] as num?)?.toInt() ?? 0;
    final maxStreak = (d['maxStreak'] as num?)?.toInt() ?? 0;
    final topPercentile = ((d['topPercentile'] as num?)?.toInt() ?? 50).clamp(1, 100);
    final topGenre = (d['topGenre'] ?? '').toString();
    final topAuthor = (d['topAuthor'] ?? '').toString();
    final novelsEq = ((d['novelsEquivalent'] as num?)?.toDouble() ?? 0).toStringAsFixed(1);
    final archetype = (d['archetype'] ?? 'explorer').toString();
    final coinsSupported = (d['coinsSupported'] as num?)?.toInt() ?? 0;
    final authorsSupported = (d['authorsSupportedCount'] as num?)?.toInt() ?? 0;
    final genres = (d['genreBreakdown'] as List? ?? [])
        .whereType<Map>()
        .map((e) => Map<String, dynamic>.from(e))
        .toList();
    final coverCollage = (d['coverCollage'] as List? ?? [])
        .map((e) => e.toString().trim())
        .where((e) => e.isNotEmpty)
        .take(6)
        .toList();

    return [
      _WrappedSlide(
        eyebrow: 'CODEX WRAPPED · $_periodKey',
        title: _archetypeLabel(archetype, l10n),
        bigStat: '$storiesRead',
        subtitle:
            '$chaptersRead ${l10n.chapters.toLowerCase()} · ${_formatDuration(totalMin, l10n)}',
        accent: const Color(0xFFF97316),
        icon: Icons.auto_stories_rounded,
        covers: coverCollage,
      ),
      _WrappedSlide(
        eyebrow: folioUpper(context, l10n.ecoV2WrappedArchetypeTitle),
        title: l10n.wrappedTopPercentile(topPercentile),
        bigStat: wordsRead >= 1000
            ? '${(wordsRead / 1000).toStringAsFixed(1)}K'
            : '$wordsRead',
        subtitle: l10n.ecoV2WrappedNovelsEq(novelsEq),
        accent: const Color(0xFFD4AF37),
        icon: Icons.workspace_premium_rounded,
      ),
      _WrappedSlide(
        eyebrow: folioUpper(context, l10n.ecoV2WrappedGenreDna),
        title: topGenre.isNotEmpty ? topGenre : l10n.explore,
        bigStat: topAuthor.isNotEmpty ? topAuthor : '$maxStreak d',
        subtitle: topAuthor.isNotEmpty
            ? l10n.ecoV2WrappedTopAuthor
            : l10n.ecoV2ReadingStreakTab,
        accent: const Color(0xFF3FA7B8),
        icon: Icons.explore_rounded,
        genres: genres,
      ),
      if (wordsWritten > 0)
        _WrappedSlide(
          eyebrow: folioUpper(context, l10n.ecoV2WritingStreakTab),
          title: l10n.author,
          bigStat: wordsWritten >= 1000
              ? '${(wordsWritten / 1000).toStringAsFixed(1)}K'
              : '$wordsWritten',
          subtitle: l10n.words,
          accent: const Color(0xFFEA580C),
          icon: Icons.edit_note_rounded,
        ),
      if (coinsSupported > 0)
        _WrappedSlide(
          eyebrow: folioUpper(context, l10n.ecoV2WrappedPatronageTitle),
          title: '$coinsSupported Codex Coin',
          bigStat: '$authorsSupported',
          subtitle: l10n.ecoV2WrappedPatronageDesc(
            '$authorsSupported',
            '$coinsSupported',
          ),
          accent: const Color(0xFFD4AF37),
          icon: Icons.volunteer_activism_rounded,
        ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final slides = _buildSlides(l10n);

    return Scaffold(
      backgroundColor: const Color(0xFF0E1017),
      body: Stack(
        children: [
          SafeArea(
            child: Column(
              children: [
                // Top Bar with Close + Monthly/Annual Toggle
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.close_rounded,
                            color: Color(0xFFFAF7F2)),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.all(3),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                              color: Colors.white.withValues(alpha: 0.14)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _periodPill(
                                l10n.ecoV2WrappedAnnual, !_monthlyMode, () {
                              if (_monthlyMode) {
                                setState(() => _monthlyMode = false);
                                _loadWrapped();
                              }
                            }),
                            _periodPill(
                                l10n.ecoV2WrappedMonthly, _monthlyMode, () {
                              if (!_monthlyMode) {
                                setState(() => _monthlyMode = true);
                                _loadWrapped();
                              }
                            }),
                          ],
                        ),
                      ),
                      const Spacer(),
                      IconButton(
                        onPressed:
                            _loading ? null : () => _loadWrapped(forceRefresh: true),
                        icon: const Icon(Icons.refresh_rounded,
                            color: Color(0xFFF97316)),
                      ),
                    ],
                  ),
                ),

                // Slide Indicators
                if (!_loading && _hasMeaningfulActivity)
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 6),
                    child: Row(
                      children: List.generate(slides.length, (i) {
                        final active = i <= _currentPage;
                        return Expanded(
                          child: Container(
                            height: 3.5,
                            margin: const EdgeInsets.symmetric(horizontal: 2.5),
                            decoration: BoxDecoration(
                              color: active
                                  ? const Color(0xFFF97316)
                                  : Colors.white.withValues(alpha: 0.18),
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        );
                      }),
                    ),
                  ),

                // Content Body
                Expanded(
                  child: _loading
                      ? const Center(
                          child: CircularProgressIndicator(
                              color: Color(0xFFF97316)))
                      : !_hasMeaningfulActivity
                          ? Center(
                              child: Padding(
                                padding: const EdgeInsets.all(28),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(Icons.auto_stories_rounded,
                                        size: 56, color: Color(0xFFF97316)),
                                    const SizedBox(height: 16),
                                    Text(
                                      l10n.wrappedNoData,
                                      textAlign: TextAlign.center,
                                      style: FolioTypography.display(
                                          fontSize: 20,
                                          color: const Color(0xFFFAF7F2)),
                                    ),
                                  ],
                                ),
                              ),
                            )
                          : RepaintBoundary(
                              key: _captureKey,
                              child: PageView.builder(
                                controller: _pageCtrl,
                                itemCount: slides.length,
                                onPageChanged: (i) =>
                                    setState(() => _currentPage = i),
                                itemBuilder: (_, i) =>
                                    _buildSlideCard(slides[i]),
                              ),
                            ),
                ),

                // Bottom Share & Claim Bonus Bar
                if (!_loading && _hasMeaningfulActivity)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 18),
                    child: SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: _sharing ? null : _shareAndClaimBonus,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFF97316),
                          foregroundColor: const Color(0xFFFAF7F2),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16)),
                        ),
                        icon: _sharing
                            ? const SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(
                                    strokeWidth: 2, color: Colors.white))
                            : const Icon(Icons.ios_share_rounded, size: 18),
                        label: Text(
                          _bonusClaimed
                              ? l10n.ecoV2WrappedShareBonusClaimed
                              : l10n.ecoV2WrappedShareBonusBtn,
                          style: FolioTypography.body(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w800,
                            color: const Color(0xFFFAF7F2),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confetti,
              blastDirectionality: BlastDirectionality.explosive,
              colors: const [
                Color(0xFFF97316),
                Color(0xFFD4AF37),
                Color(0xFFFAF7F2),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _periodPill(String label, bool active, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: active ? const Color(0xFFF97316) : Colors.transparent,
          borderRadius: BorderRadius.circular(9),
        ),
        child: Text(
          label,
          style: FolioTypography.body(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: active ? Colors.white : const Color(0xFFB2B7C4),
          ),
        ),
      ),
    );
  }

  Widget _buildSlideCard(_WrappedSlide s) {
    return Container(
      margin: const EdgeInsets.fromLTRB(18, 10, 18, 10),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF151824),
            Color.lerp(const Color(0xFF0E1017), s.accent, 0.18)!,
            const Color(0xFF0B0D13),
          ],
        ),
        border: Border.all(color: s.accent.withValues(alpha: 0.45), width: 1.2),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: s.accent.withValues(alpha: 0.16),
              shape: BoxShape.circle,
              border: Border.all(color: s.accent.withValues(alpha: 0.5)),
            ),
            child: Icon(s.icon, size: 30, color: s.accent),
          ),
          const SizedBox(height: 18),
          Text(
            s.eyebrow,
            textAlign: TextAlign.center,
            style: FolioTypography.mono(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: s.accent,
              letterSpacing: 1.1,
            ),
          ),
          const SizedBox(height: 12),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              s.bigStat,
              maxLines: 1,
              style: FolioTypography.display(
                fontSize: 58,
                fontWeight: FontWeight.w900,
                color: const Color(0xFFFAF7F2),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            s.title,
            textAlign: TextAlign.center,
            style: FolioTypography.display(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: const Color(0xFFFAF7F2),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            s.subtitle,
            textAlign: TextAlign.center,
            style: FolioTypography.body(
              fontSize: 14,
              color: const Color(0xFFB2B7C4),
            ),
          ),
          if (s.covers.isNotEmpty) ...[
            const SizedBox(height: 18),
            SizedBox(
              height: 82,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: s.covers.take(5).map((url) {
                  return Container(
                    width: 52,
                    height: 78,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: s.accent.withValues(alpha: 0.55),
                        width: 1,
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(7),
                      child: CodexCachedImage(
                        imageUrl: url,
                        fit: BoxFit.cover,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
          if (s.genres.isNotEmpty) ...[
            const SizedBox(height: 20),
            ...s.genres.take(4).map((g) {
              final maxS = (s.genres.first['score'] as num?)?.toDouble() ?? 1;
              final sc = (g['score'] as num?)?.toDouble() ?? 0;
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: [
                    SizedBox(
                      width: 96,
                      child: Text(
                        (g['genre'] ?? '').toString(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: FolioTypography.mono(
                            fontSize: 10.5, color: const Color(0xFFFAF7F2)),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: (sc / (maxS <= 0 ? 1 : maxS)).clamp(0.08, 1.0),
                          minHeight: 7,
                          backgroundColor: Colors.white.withValues(alpha: 0.1),
                          color: s.accent,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
          const Spacer(),
          Text(
            'CODEX · READ & WRITE',
            style: FolioTypography.mono(
              fontSize: 10,
              color: Colors.white.withValues(alpha: 0.35),
              letterSpacing: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

class _WrappedSlide {
  final String eyebrow;
  final String title;
  final String bigStat;
  final String subtitle;
  final Color accent;
  final IconData icon;
  final List<Map<String, dynamic>> genres;
  final List<String> covers;

  const _WrappedSlide({
    required this.eyebrow,
    required this.title,
    required this.bigStat,
    required this.subtitle,
    required this.accent,
    required this.icon,
    this.genres = const [],
    this.covers = const [],
  });
}
