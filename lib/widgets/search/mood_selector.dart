import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:codex_app/gen_l10n/app_localizations.dart';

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

    final List<Map<String, dynamic>> moods = [
      {
        "label": l10n.moodSad,
        "emoji": "🌧️",
        "tag": "#hüzün",
        "colors": [const Color(0xFF667eea), const Color(0xFF764ba2)],
      },
      {
        "label": l10n.moodExciting,
        "emoji": "⚡",
        "tag": "#aksiyon",
        "colors": [const Color(0xFFf5576c), const Color(0xFFff6b6b)],
      },
      {
        "label": l10n.moodRomantic,
        "emoji": "💖",
        "tag": "#aşk",
        "colors": [const Color(0xFFf093fb), const Color(0xFFe84393)],
      },
      {
        "label": l10n.moodScary,
        "emoji": "👻",
        "tag": "#korku",
        "colors": [const Color(0xFF2D3436), const Color(0xFF636E72)],
      },
      {
        "label": l10n.moodRelaxing,
        "emoji": "🌿",
        "tag": "#huzur",
        "colors": [const Color(0xFF00b894), const Color(0xFF55efc4)],
      },
      {
        "label": l10n.moodMysterious,
        "emoji": "🕵️",
        "tag": "#gizem",
        "colors": [const Color(0xFF0984e3), const Color(0xFF74b9ff)],
      },
      {
        "label": l10n.moodFunny,
        "emoji": "😂",
        "tag": "#komedi",
        "colors": [const Color(0xFFfdcb6e), const Color(0xFFf39c12)],
      },
    ];

    return SizedBox(
      height: 110,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: moods.length,
        itemBuilder: (context, index) {
          final mood = moods[index];
          final isSelected = _selectedIndex == index;
          final List<Color> colors = mood['colors'];

          return Padding(
            padding: const EdgeInsets.only(right: 12),
            child: GestureDetector(
              onTap: () {
                setState(() => _selectedIndex = index);
                widget.onMoodSelected(mood['tag'], mood['label']);
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOutBack,
                width: isSelected ? 110 : 100,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: colors,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: colors.first.withValues(alpha: isSelected ? 0.5 : 0.25),
                      blurRadius: isSelected ? 16 : 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                  border: isSelected
                      ? Border.all(color: Colors.white, width: 2)
                      : null,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Emoji
                    AnimatedDefaultTextStyle(
                      duration: const Duration(milliseconds: 300),
                      style: TextStyle(
                        fontSize: isSelected ? 36 : 30,
                      ),
                      child: Text(mood['emoji']),
                    ),
                    const SizedBox(height: 8),
                    // Label
                    Text(
                      mood['label'],
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 12,
                      ),
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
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
