import 'package:flutter/material.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_bento.dart';

class StorySettingsSection extends StatelessWidget {
  final bool isOriginal;
  final bool isMature;
  final int freeChapters;
  final bool canEditOriginal;
  final Function(bool) onOriginalChanged;
  final Function(bool) onMatureChanged;
  final Function(int) onFreeChaptersChanged;
  final Color primaryColor;

  const StorySettingsSection({
    super.key,
    required this.isOriginal,
    required this.isMature,
    required this.freeChapters,
    this.canEditOriginal = false,
    required this.onOriginalChanged,
    required this.onMatureChanged,
    required this.onFreeChaptersChanged,
    required this.primaryColor,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(l10n.settings, t),
        const SizedBox(height: 8),
        FolioBentoCard(
          borderRadius: FolioMetrics.midRadius,
          padding: const EdgeInsets.all(16),
          backgroundColor: t.surfaceCard,
          borderColor: t.borderSubtle,
          child: Column(
            children: [
              if (canEditOriginal) ...[
                Row(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: t.signalCoral.withValues(alpha: 0.14),
                        borderRadius:
                            BorderRadius.circular(FolioMetrics.innerRadius),
                      ),
                      child: Icon(Icons.diamond_outlined,
                          color: t.signalCoral, size: 19),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.codexOriginals,
                            style: FolioTypography.body(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w700,
                              color: t.inkPrimary,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            l10n.isStoryPaidQuestion,
                            style: FolioTypography.body(
                                fontSize: 12, color: t.inkSecondary),
                          ),
                        ],
                      ),
                    ),
                    Switch(
                      value: isOriginal,
                      activeThumbColor: t.signalCoral,
                      onChanged: onOriginalChanged,
                    ),
                  ],
                ),
                if (isOriginal) ...[
                  const SizedBox(height: 12),
                  Divider(color: t.borderSubtle, thickness: FolioMetrics.hairline),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        l10n.freeChaptersCountLabel,
                        style: FolioTypography.body(color: t.inkPrimary),
                      ),
                      FolioMonoBadge(
                        label: "$freeChapters",
                        backgroundColor: t.signalCoral.withValues(alpha: 0.14),
                        textColor: t.signalCoral,
                      ),
                    ],
                  ),
                  Slider(
                    value: freeChapters.toDouble(),
                    min: 1,
                    max: 10,
                    divisions: 9,
                    activeColor: t.signalCoral,
                    onChanged: (v) => onFreeChaptersChanged(v.toInt()),
                  ),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: t.petrolTeal.withValues(alpha: 0.1),
                      borderRadius:
                          BorderRadius.circular(FolioMetrics.innerRadius),
                      border: Border.all(
                        color: t.petrolTeal.withValues(alpha: 0.35),
                        width: FolioMetrics.hairline,
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.info_outline, color: t.petrolTeal, size: 18),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            l10n.codexOriginalsFreeChaptersInfo,
                            style: FolioTypography.body(
                                fontSize: 12, color: t.petrolTeal),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 12),
                Divider(color: t.borderSubtle, thickness: FolioMetrics.hairline),
              ],
              Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: (isMature ? t.statusDanger : t.inkMuted)
                          .withValues(alpha: 0.14),
                      borderRadius:
                          BorderRadius.circular(FolioMetrics.innerRadius),
                    ),
                    child: Icon(
                      Icons.eighteen_up_rating_rounded,
                      color: isMature ? t.statusDanger : t.inkMuted,
                      size: 19,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.adultContentWarning,
                          style: FolioTypography.body(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                            color: t.inkPrimary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          l10n.matureContentInfo,
                          style: FolioTypography.body(
                              fontSize: 12, color: t.inkSecondary),
                        ),
                      ],
                    ),
                  ),
                  Switch(
                    value: isMature,
                    activeThumbColor: t.statusDanger,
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

  Widget _buildSectionTitle(String title, FolioTokens t) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        title.toUpperCase(),
        style: FolioTypography.mono(
          color: t.inkMuted,
          letterSpacing: 1.1,
        ),
      ),
    );
  }
}
