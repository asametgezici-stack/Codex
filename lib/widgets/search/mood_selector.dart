import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../theme/mobile_folio_theme.dart';

/// Tactile Neo-Swiss mood filter blocks replacing legacy gradient tiles.
class MoodSelector extends StatefulWidget {
  final Function(String mood, String label) onMoodSelected;
  final Map<String, int> moodCounts;
  final String? selectedMoodKey;

  const MoodSelector({
    super.key,
    required this.onMoodSelected,
    this.moodCounts = const {},
    this.selectedMoodKey,
  });

  @override
  State<MoodSelector> createState() => _MoodSelectorState();
}

class _MoodSelectorState extends State<MoodSelector> {
  int? _selectedIndex;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    final List<Map<String, dynamic>> moods = [
      {
        'key': 'sad',
        'label': l10n.moodSad,
        'code': '01',
        'icon': Icons.water_drop_rounded,
        'tag': 'mood:sad',
        'accent': t.petrolTeal,
      },
      {
        'key': 'action',
        'label': l10n.moodExciting,
        'code': '02',
        'icon': Icons.bolt_rounded,
        'tag': 'mood:action',
        'accent': t.signalCoral,
      },
      {
        'key': 'romance',
        'label': l10n.moodRomantic,
        'code': '03',
        'icon': Icons.favorite_rounded,
        'tag': 'mood:romance',
        'accent': t.signalCoral,
      },
      {
        'key': 'horror',
        'label': l10n.moodScary,
        'code': '04',
        'icon': Icons.nights_stay_rounded,
        'tag': 'mood:horror',
        'accent': t.inkPrimary,
      },
      {
        'key': 'calm',
        'label': l10n.moodRelaxing,
        'code': '05',
        'icon': Icons.spa_rounded,
        'tag': 'mood:calm',
        'accent': t.statusSuccess,
      },
      {
        'key': 'mystery',
        'label': l10n.moodMysterious,
        'code': '06',
        'icon': Icons.visibility_rounded,
        'tag': 'mood:mystery',
        'accent': t.petrolTeal,
      },
      {
        'key': 'comedy',
        'label': l10n.moodFunny,
        'code': '07',
        'icon': Icons.sentiment_satisfied_alt_rounded,
        'tag': 'mood:comedy',
        'accent': t.statusWarning,
      },
    ];

    return SizedBox(
      height: 112,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: moods.length,
        itemBuilder: (context, index) {
          final mood = moods[index];
          final String moodKey = mood['key'] as String;
          final int count = widget.moodCounts[moodKey] ?? 0;
          final bool isSelected = widget.selectedMoodKey != null
              ? widget.selectedMoodKey == moodKey
              : _selectedIndex == index;
          final Color accent = mood['accent'] as Color;

          return Padding(
            padding: const EdgeInsets.only(right: 10),
            child: GestureDetector(
              onTap: () {
                HapticFeedback.selectionClick();
                setState(() => _selectedIndex = index);
                widget.onMoodSelected(mood['tag'] as String, mood['label'] as String);
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutCubic,
                width: 112,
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
                    Row(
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
                        if (count > 0)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? Colors.white.withValues(alpha: 0.18)
                                  : t.surfaceElevated,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              '$count',
                              style: FolioTypography.mono(
                                color: isSelected ? t.contrastInk : t.inkMuted,
                                fontSize: 9.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                      ],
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
