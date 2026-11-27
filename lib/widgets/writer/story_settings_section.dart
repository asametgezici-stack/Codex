import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

class StorySettingsSection extends StatelessWidget {
  final bool isOriginal;
  final bool isMature;
  final int freeChapters;
  final Function(bool) onOriginalChanged;
  final Function(bool) onMatureChanged;
  final Function(int) onFreeChaptersChanged;
  final Color primaryColor;

  const StorySettingsSection({
    super.key,
    required this.isOriginal,
    required this.isMature,
    required this.freeChapters,
    required this.onOriginalChanged,
    required this.onMatureChanged,
    required this.onFreeChaptersChanged,
    required this.primaryColor,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(l10n.settings),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: primaryColor.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: primaryColor.withValues(alpha: 0.2)),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Icon(Icons.diamond_outlined, color: primaryColor),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(l10n.codexOriginals,
                            style: GoogleFonts.montserrat(
                                fontWeight: FontWeight.bold, fontSize: 16)),
                        const SizedBox(height: 4),
                        Text(l10n.isStoryPaidQuestion,
                            style: const TextStyle(
                                fontSize: 12, color: Colors.grey)),
                      ],
                    ),
                  ),
                  Switch(
                    value: isOriginal,
                    activeThumbColor: primaryColor,
                    onChanged: onOriginalChanged,
                  ),
                ],
              ),
              if (isOriginal) ...[
                const SizedBox(height: 12),
                const Divider(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(l10n.freeChaptersCountLabel,
                        style: GoogleFonts.montserrat(
                            fontSize: 13, fontWeight: FontWeight.w500)),
                    Text("$freeChapters",
                        style: TextStyle(
                            fontWeight: FontWeight.bold, color: primaryColor)),
                  ],
                ),
                Slider(
                  value: freeChapters.toDouble(),
                  min: 1,
                  max: 10,
                  divisions: 9,
                  activeColor: primaryColor,
                  onChanged: (v) => onFreeChaptersChanged(v.toInt()),
                ),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.blue.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.blue.withValues(alpha: 0.3)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.info_outline, color: Colors.blue, size: 20),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          l10n.codexOriginalsFreeChaptersInfo,
                          style: const TextStyle(fontSize: 11, color: Colors.blue),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 12),
              const Divider(),
              Row(
                children: [
                   Icon(Icons.eighteen_up_rating_rounded, color: isMature ? Colors.red : Colors.grey),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(l10n.adultContentWarning,
                            style: GoogleFonts.montserrat(
                                fontWeight: FontWeight.bold, fontSize: 16)),
                        const SizedBox(height: 4),
                        Text(l10n.matureContentInfo,
                            style: const TextStyle(
                                fontSize: 12, color: Colors.grey)),
                      ],
                    ),
                  ),
                  Switch(
                    value: isMature,
                    activeColor: Colors.red,
                    onChanged: onMatureChanged,
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(title.toUpperCase(),
            style: GoogleFonts.montserrat(
                fontWeight: FontWeight.bold,
                fontSize: 12,
                color: Colors.blueGrey[600],
                letterSpacing: 1.1)));
  }
}
