import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_bento.dart';

/// Modular Neo-Swiss curated collections slider for Discovery.
class FeaturedCollectionsSlider extends StatefulWidget {
  final Function(String query, String title) onCollectionSelected;

  const FeaturedCollectionsSlider({
    super.key,
    required this.onCollectionSelected,
  });

  @override
  State<FeaturedCollectionsSlider> createState() =>
      _FeaturedCollectionsSliderState();
}

class _FeaturedCollectionsSliderState extends State<FeaturedCollectionsSlider> {
  late final PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.90);
    _startAutoScroll();
  }

  void _startAutoScroll() {
    Future.delayed(const Duration(seconds: 5), () {
      if (!mounted) return;
      final next = (_currentPage + 1) % 4;
      if (_pageController.hasClients) {
        _pageController.animateToPage(
          next,
          duration: const Duration(milliseconds: 520),
          curve: Curves.easeOutCubic,
        );
      }
      _startAutoScroll();
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    final List<Map<String, dynamic>> collections = [
      {
        'title': l10n.bestOfWeek,
        'subtitle': l10n.bestOfWeekDesc,
        'query': 'collection:weekly_best',
        'code': folioUpper(context, l10n.topTenBadge),
        'accent': t.signalCoral,
        'icon': Icons.trending_up_rounded,
      },
      {
        'title': l10n.editorsChoice,
        'subtitle': l10n.editorsChoiceDesc,
        'query': 'collection:editors_choice',
        'code': folioUpper(context, l10n.editorsChoice),
        'accent': t.petrolTeal,
        'icon': Icons.verified_rounded,
      },
      {
        'title': l10n.hiddenGems,
        'subtitle': l10n.hiddenGemsDesc,
        'query': 'collection:hidden_gems',
        'code': folioUpper(context, l10n.curatedBadge),
        'accent': t.statusSuccess,
        'icon': Icons.diamond_rounded,
      },
      {
        'title': l10n.shortAndSweet,
        'subtitle': l10n.shortAndSweetDesc,
        'query': 'collection:short_stories',
        'code': folioUpper(context, l10n.shortAndSweet),
        'accent': t.signalCoral,
        'icon': Icons.timelapse_rounded,
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FolioSectionHeader(
          title: l10n.featuredCollections,
          accentColor: t.petrolTeal,
          actionLabel: folioUpper(context, l10n.curatedBadge),
          onActionTap: () => widget.onCollectionSelected(
            collections[_currentPage]['query'] as String,
            collections[_currentPage]['title'] as String,
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 158,
          child: PageView.builder(
            controller: _pageController,
            physics: const BouncingScrollPhysics(),
            itemCount: collections.length,
            onPageChanged: (i) => setState(() => _currentPage = i),
            itemBuilder: (context, index) {
              final item = collections[index];
              final Color accent = item['accent'] as Color;
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: FolioBentoCard(
                  onTap: () {
                    HapticFeedback.selectionClick();
                    widget.onCollectionSelected(
                      item['query'] as String,
                      item['title'] as String,
                    );
                  },
                  backgroundColor: index.isEven ? t.contrastBlock : t.surfaceCard,
                  borderColor:
                      index.isEven ? t.borderSubtle : accent.withValues(alpha: 0.45),
                  padding: const EdgeInsets.all(16),
                  child: _CollectionInnerContent(
                    title: item['title'] as String,
                    subtitle: item['subtitle'] as String,
                    code: item['code'] as String,
                    accent: accent,
                    icon: item['icon'] as IconData,
                    inverted: index.isEven,
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(collections.length, (i) {
            final isCurrent = i == _currentPage;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 240),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: isCurrent ? 22 : 7,
              height: 4,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(2),
                color: isCurrent
                    ? (collections[i]['accent'] as Color)
                    : t.borderSubtle,
              ),
            );
          }),
        ),
      ],
    );
  }
}

class _CollectionInnerContent extends StatelessWidget {
  final String title;
  final String subtitle;
  final String code;
  final Color accent;
  final IconData icon;
  final bool inverted;

  const _CollectionInnerContent({
    required this.title,
    required this.subtitle,
    required this.code,
    required this.accent,
    required this.icon,
    required this.inverted,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.folio;
    final fg = inverted ? t.contrastInk : t.inkPrimary;
    final subFg = inverted
        ? t.contrastInk.withValues(alpha: 0.72)
        : t.inkSecondary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: accent,
                borderRadius: BorderRadius.circular(FolioMetrics.innerRadius),
              ),
              child: Icon(icon, color: Colors.white, size: 18),
            ),
            const SizedBox(width: 10),
            FolioMonoBadge(
              label: code,
              backgroundColor: inverted
                  ? t.contrastInk.withValues(alpha: 0.12)
                  : t.surfaceElevated,
              textColor: inverted ? t.contrastInk : accent,
              borderColor: Colors.transparent,
              fontSize: 9.5,
            ),
            const Spacer(),
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: inverted
                    ? t.contrastInk.withValues(alpha: 0.12)
                    : t.surfaceElevated,
                borderRadius: BorderRadius.circular(FolioMetrics.innerRadius),
              ),
              child: Icon(Icons.arrow_forward_rounded, color: accent, size: 16),
            ),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: FolioTypography.display(
                color: fg,
                fontSize: 18,
                letterSpacing: -0.4,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              subtitle,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: FolioTypography.body(color: subFg, fontSize: 12, height: 1.3),
            ),
          ],
        ),
      ],
    );
  }
}
