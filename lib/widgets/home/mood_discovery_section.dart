import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../screens/search_screen.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_bento.dart';

/// 6 rich gradient atmospheric mood cards matching Web's Discover by Mood grid.
class MoodDiscoverySection extends StatelessWidget {
  const MoodDiscoverySection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    final moods = <_MoodCardSpec>[
      _MoodCardSpec(
        title: l10n.homeMoodActionTitle,
        subtitle: l10n.homeMoodActionSub,
        icon: Icons.bolt_rounded,
        colors: const [Color(0xFF9A1B1B), Color(0xFFE84A27)],
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => SearchScreen(
              initialQuery: 'mood:action',
              initialFilterTitle: l10n.homeMoodActionTitle,
            ),
          ),
        ),
      ),
      _MoodCardSpec(
        title: l10n.homeMoodMysteryTitle,
        subtitle: l10n.homeMoodMysterySub,
        icon: Icons.dark_mode_rounded,
        colors: const [Color(0xFF151932), Color(0xFF312E81)],
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => SearchScreen(
              initialQuery: 'mood:mystery',
              initialFilterTitle: l10n.homeMoodMysteryTitle,
            ),
          ),
        ),
      ),
      _MoodCardSpec(
        title: l10n.homeMoodRomanceTitle,
        subtitle: l10n.homeMoodRomanceSub,
        icon: Icons.favorite_rounded,
        colors: const [Color(0xFF7A1845), Color(0xFFE11D48)],
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => SearchScreen(
              initialQuery: 'mood:romance',
              initialFilterTitle: l10n.homeMoodRomanceTitle,
            ),
          ),
        ),
      ),
      _MoodCardSpec(
        title: l10n.homeMoodFantasyTitle,
        subtitle: l10n.homeMoodFantasySub,
        icon: Icons.auto_awesome_rounded,
        colors: const [Color(0xFF0B3B3C), Color(0xFF1D7A74)],
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const SearchScreen(initialCategory: 'Fantastik'),
          ),
        ),
      ),
      _MoodCardSpec(
        title: l10n.homeMoodQuickTitle,
        subtitle: l10n.homeMoodQuickSub,
        icon: Icons.timer_rounded,
        colors: const [Color(0xFF7C3E07), Color(0xFFD97706)],
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => SearchScreen(
              initialQuery: 'collection:short_stories',
              initialFilterTitle: l10n.homeQuickReadsTitle,
            ),
          ),
        ),
      ),
      _MoodCardSpec(
        title: l10n.homeMoodAudioTitle,
        subtitle: l10n.homeMoodAudioSub,
        icon: Icons.headphones_rounded,
        colors: const [Color(0xFF082430), Color(0xFF237B91)],
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => SearchScreen(
              initialQuery: 'format:audio',
              initialFilterTitle: l10n.audioStory,
            ),
          ),
        ),
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FolioSectionHeader(
          title: l10n.homeDiscoverByMood,
          accentColor: t.signalCoral,
        ),
        Padding(
          padding: const EdgeInsets.only(left: 16, right: 16, top: 4, bottom: 12),
          child: Text(
            l10n.homeDiscoverByMoodSub,
            style: FolioTypography.body(color: t.inkSecondary, fontSize: 12),
          ),
        ),
        SizedBox(
          height: 126,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            physics: const BouncingScrollPhysics(),
            itemCount: moods.length,
            separatorBuilder: (_, __) => const SizedBox(width: 10),
            itemBuilder: (context, index) {
              final m = moods[index];
              return GestureDetector(
                onTap: () {
                  HapticFeedback.selectionClick();
                  m.onTap();
                },
                child: Container(
                  width: 168,
                  padding: const EdgeInsets.all(13),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: m.colors,
                    ),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.16),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: m.colors.last.withValues(alpha: 0.24),
                        blurRadius: 14,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            height: 32,
                            width: 32,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(m.icon, color: Colors.white, size: 17),
                          ),
                          Icon(
                            Icons.arrow_forward_rounded,
                            color: Colors.white.withValues(alpha: 0.78),
                            size: 16,
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            m.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: FolioTypography.display(
                              color: Colors.white,
                              fontSize: 13.5,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.2,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            m.subtitle,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: FolioTypography.body(
                              color: Colors.white.withValues(alpha: 0.82),
                              fontSize: 10.5,
                              height: 1.25,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _MoodCardSpec {
  final String title;
  final String subtitle;
  final IconData icon;
  final List<Color> colors;
  final VoidCallback onTap;

  const _MoodCardSpec({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.colors,
    required this.onTap,
  });
}
