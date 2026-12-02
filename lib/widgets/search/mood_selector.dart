import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../theme/mobile_folio_theme.dart';

/// Tactile Neo-Swiss mood filter blocks replacing legacy gradient tiles.
class MoodSelector extends StatefulWidget {
  final Function(String mood, String label) onMoodSelected;

  const MoodSelector({super.key, required this.onMoodSelected});

  @override
  State<MoodSelector> createState() => _MoodSelectorState();
}

class _MoodSelectorState extends State<MoodSelector> {
  int? _selectedIndex;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final bool isTr = l10n.localeName == 'tr';

    final List<Map<String, dynamic>> moods = [
      {
        'label': l10n.moodSad,
        'code': '01',
        'icon': Icons.water_drop_rounded,
        'tag': isTr ? '#hüzün' : '#sad',
        'accent': t.petrolTeal,
      },
      {
        'label': l10n.moodExciting,
        'code': '02',
        'icon': Icons.bolt_rounded,
        'tag': isTr ? '#aksiyon' : '#action',
        'accent': t.signalCoral,
      },
      {
        'label': l10n.moodRomantic,
        'code': '03',
        'icon': Icons.favorite_rounded,
        'tag': isTr ? '#aşk' : '#romance',
        'accent': t.signalCoral,
      },
      {
        'label': l10n.moodScary,
        'code': '04',
        'icon': Icons.nights_stay_rounded,
        'tag': isTr ? '#korku' : '#horror',
        'accent': t.inkPrimary,
      },
      {
        'label': l10n.moodRelaxing,
        'code': '05',
        'icon': Icons.spa_rounded,
        'tag': isTr ? '#huzur' : '#calm',
        'accent': t.statusSuccess,
      },
      {
        'label': l10n.moodMysterious,
        'code': '06',
        'icon': Icons.visibility_rounded,
        'tag': isTr ? '#gizem' : '#mystery',
        'accent': t.petrolTeal,
      },
      {
        'label': l10n.moodFunny,
        'code': '07',
        'icon': Icons.sentiment_satisfied_alt_rounded,
        'tag': isTr ? '#komedi' : '#comedy',
        'accent': t.statusWarning,
      },
    ];

    return SizedBox(
      height: 108,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: moods.length,
        itemBuilder: (context, index) {
          final mood = moods[index];
          final bool isSelected = _selectedIndex == index;
          final Color accent = mood['accent'] as Color;

          return Padding(
            padding: const EdgeInsets.only(right: 10),
            child: GestureDetector(
              onTap: () {
                HapticFeedback.selectionClick();
                setState(() => _selectedIndex = index);
                widget.onMoodSelected(mood['tag'], mood['label']);
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutCubic,
                width: 106,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isSelected ? t.contrastBlock : t.surfaceCard,
                  borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
                  border: Border.all(
                    color: isSelected ? accent : t.borderSubtle,
                    width: isSelected ? 1.5 : FolioMetrics.hairline,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? accent
                            : accent.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(
                          FolioMetrics.innerRadius,
                        ),
                      ),
                      child: Icon(
                        mood['icon'] as IconData,
                        size: 16,
                        color: isSelected ? Colors.white : accent,
                      ),
                    ),
                    Text(
                      mood['label'] as String,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: FolioTypography.display(
                        color: isSelected ? t.contrastInk : t.inkPrimary,
                        fontSize: 13,
                        letterSpacing: -0.25,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
