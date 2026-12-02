import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:codex_app/utils/category_helper.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_bento.dart';
import '../mobile/folio_buttons.dart';

class StoryInformationSection extends StatefulWidget {
  final String summary;
  final List<dynamic> mainCharacters;
  final List<dynamic> tags;
  final List<dynamic> categories;
  final String targetAudience;
  final bool isMature;
  final bool isOriginal;
  final String copyright;
  final String? authorNote;
  final VoidCallback onExploreWorld;
  final Function(String charName)? onCharacterChatTap;
  final Color? dominantColor;
  final Color? vibrantColor;

  const StoryInformationSection({
    super.key,
    required this.summary,
    required this.mainCharacters,
    required this.tags,
    this.categories = const [],
    required this.targetAudience,
    required this.isMature,
    required this.isOriginal,
    required this.copyright,
    this.authorNote,
    required this.onExploreWorld,
    this.onCharacterChatTap,
    this.dominantColor,
    this.vibrantColor,
  });

  static const Color luxuryGold = Color(0xFFC5A059);

  @override
  State<StoryInformationSection> createState() =>
      _StoryInformationSectionState();
}

class _StoryInformationSectionState extends State<StoryInformationSection> {
  bool _isSummaryExpanded = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final Color badgeAccent = widget.dominantColor ?? t.signalCoral;
    final bool isLongSummary = widget.summary.length > 180;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.authorNote != null && widget.authorNote!.trim().isNotEmpty)
            Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: t.statusWarning.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                border: Border(
                  left: BorderSide(color: t.statusWarning, width: 3.5),
                  top: BorderSide(
                      color: t.statusWarning.withValues(alpha: 0.3),
                      width: FolioMetrics.hairline),
                  right: BorderSide(
                      color: t.statusWarning.withValues(alpha: 0.3),
                      width: FolioMetrics.hairline),
                  bottom: BorderSide(
                      color: t.statusWarning.withValues(alpha: 0.3),
                      width: FolioMetrics.hairline),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.push_pin_rounded,
                          color: t.statusWarning, size: 14),
                      const SizedBox(width: 6),
                      Text(
                        l10n.authorsNoteUpper,
                        style: FolioTypography.mono(
                          color: t.statusWarning,
                          letterSpacing: 1.0,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.authorNote!.trim(),
                    style: FolioTypography.body(
                      height: 1.55,
                      color: t.inkPrimary,
                    ).copyWith(fontStyle: FontStyle.italic),
                  ),
                ],
              ),
            ),

          FolioBentoCard(
            borderRadius: FolioMetrics.midRadius,
            padding: const EdgeInsets.all(18),
            backgroundColor: t.surfaceCard,
            borderColor: t.borderSubtle,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.auto_stories_outlined,
                            color: badgeAccent, size: 15),
                        const SizedBox(width: 6),
                        Text(
                          l10n.about.toUpperCase(),
                          style: FolioTypography.mono(
                            color: t.inkMuted,
                            letterSpacing: 1.0,
                          ),
                        ),
                      ],
                    ),
                    if (isLongSummary)
                      GestureDetector(
                        onTap: () {
                          HapticFeedback.selectionClick();
                          setState(() =>
                              _isSummaryExpanded = !_isSummaryExpanded);
                        },
                        child: Row(
                          children: [
                            Text(
                              _isSummaryExpanded
                                  ? l10n.showLess
                                  : l10n.readMore,
                              style: FolioTypography.mono(
                                color: t.signalCoral,
                              ),
                            ),
                            Icon(
                              _isSummaryExpanded
                                  ? Icons.keyboard_arrow_up_rounded
                                  : Icons.keyboard_arrow_down_rounded,
                              color: t.signalCoral,
                              size: 16,
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 12),
                AnimatedCrossFade(
                  firstChild: Text(
                    widget.summary,
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                    style: FolioTypography.body(
                      fontSize: 14,
                      height: 1.65,
                      color: t.inkPrimary,
                    ),
                    textAlign: TextAlign.start,
                  ),
                  secondChild: Text(
                    widget.summary,
                    style: FolioTypography.body(
                      fontSize: 14,
                      height: 1.65,
                      color: t.inkPrimary,
                    ),
                    textAlign: TextAlign.start,
                  ),
                  crossFadeState: _isSummaryExpanded || !isLongSummary
                      ? CrossFadeState.showSecond
                      : CrossFadeState.showFirst,
                  duration: const Duration(milliseconds: 240),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          if (widget.mainCharacters.isNotEmpty) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  l10n.characters.toUpperCase(),
                  style: FolioTypography.mono(
                    color: t.inkMuted,
                    letterSpacing: 1.2,
                  ),
                ),
                FolioMonoBadge(
                  label: l10n.charactersCountNoun(widget.mainCharacters.length),
                  backgroundColor: t.surfaceElevated,
                  textColor: t.inkSecondary,
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 88,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: widget.mainCharacters.length,
                separatorBuilder: (c, i) => const SizedBox(width: 14),
                itemBuilder: (context, idx) {
                  final charName = widget.mainCharacters[idx].toString();
                  return _CharacterSquircleTile(
                    charName: charName,
                    onTap: () =>
                        _showCharacterDetailSheet(context, charName, badgeAccent),
                    t: t,
                    accent: badgeAccent,
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
          ],

          Divider(
              height: 1,
              thickness: FolioMetrics.hairline,
              color: t.borderSubtle),
          const SizedBox(height: 18),

          Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.start,
            children: [
              if (widget.isMature)
                _buildMetaChip(l10n.adultWarning,
                    t.statusDanger.withValues(alpha: 0.12), t.statusDanger, t),
              ...widget.categories.map((c) => _buildMetaChip(
                    CategoryHelper.getTranslatedCategory(context, c.toString()),
                    t.signalCoral.withValues(alpha: 0.12),
                    t.signalCoral,
                    t,
                  )),
              if (widget.targetAudience != l10n.general &&
                  widget.targetAudience != 'Genel' &&
                  widget.targetAudience != 'General')
                _buildMetaChip(
                  widget.targetAudience,
                  t.surfaceElevated,
                  t.inkPrimary,
                  t,
                ),
              ...widget.tags.map((tag) => _buildMetaChip(
                    "#$tag",
                    t.surfaceCard,
                    t.inkSecondary,
                    t,
                  )),
            ],
          ),
          const SizedBox(height: 20),

          Divider(
              height: 1,
              thickness: FolioMetrics.hairline,
              color: t.borderSubtle),
          const SizedBox(height: 18),

          _buildCopyrightSection(context, widget.copyright, l10n, t),
          const SizedBox(height: 16),

          FolioTactileButton(
            label: l10n.exploreStoryWorld,
            leadingIcon: Icons.public_rounded,
            variant: FolioButtonVariant.outlineHairline,
            expanded: true,
            trailingArrow: true,
            onPressed: widget.onExploreWorld,
          ),
        ],
      ),
    );
  }

  void _showCharacterDetailSheet(
      BuildContext context, String charName, Color accent) {
    final l10n = AppLocalizations.of(context)!;
    final bool isTr = l10n.localeName == 'tr';
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black54,
      isScrollControlled: true,
      builder: (sheetCtx) {
        final t = sheetCtx.folio;
        return Container(
          padding: EdgeInsets.fromLTRB(
              24, 14, 24, MediaQuery.of(sheetCtx).padding.bottom + 24),
          decoration: BoxDecoration(
            color: t.surfaceCard,
            borderRadius: const BorderRadius.vertical(
                top: Radius.circular(FolioMetrics.outerRadius)),
            border:
                Border.all(color: t.borderSubtle, width: FolioMetrics.hairline),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: t.borderSubtle,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 24),
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: t.contrastBlock,
                  borderRadius:
                      BorderRadius.circular(FolioMetrics.midRadius),
                  border: Border.all(color: accent, width: 1.5),
                ),
                child: Center(
                  child: Text(
                    charName.isNotEmpty ? charName[0].toUpperCase() : '?',
                    style: FolioTypography.display(
                      color: t.contrastInk,
                      fontSize: 28,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                charName,
                style: FolioTypography.display(
                  fontSize: 22,
                  color: t.inkPrimary,
                ),
              ),
              const SizedBox(height: 18),
              FolioBentoCard(
                borderRadius: FolioMetrics.midRadius,
                padding: const EdgeInsets.all(16),
                backgroundColor: t.bgCanvas,
                borderColor: t.borderSubtle,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.exploreStoryWorld.toUpperCase(),
                      style: FolioTypography.mono(
                        color: t.signalCoral,
                        letterSpacing: 1.0,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      isTr
                          ? '$charName hakkında daha fazla bilgi için Hikaye Evreni veya AI Karakter Sohbeti\'ni açabilirsiniz.'
                          : 'Open Story World or AI Character Chat to explore more about $charName.',
                      style: FolioTypography.body(
                        color: t.inkPrimary,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              if (widget.onCharacterChatTap != null)
                FolioTactileButton(
                  label: "CODEX AI CHAT",
                  leadingIcon: Icons.auto_awesome_rounded,
                  variant: FolioButtonVariant.primaryCoral,
                  expanded: true,
                  trailingArrow: true,
                  onPressed: () {
                    Navigator.pop(sheetCtx);
                    widget.onCharacterChatTap!(charName);
                  },
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCopyrightSection(
      BuildContext context, String? id, AppLocalizations l10n, FolioTokens t) {
    String label = l10n.allRightsReserved;
    String desc = l10n.allRightsReservedDesc;
    IconData icon = Icons.copyright_rounded;
    Color color = t.petrolTeal;

    if (id == 'publicDomain') {
      label = l10n.publicDomain;
      desc = l10n.publicDomainDesc;
      icon = Icons.public_rounded;
      color = t.statusSuccess;
    } else if (id == 'creativeCommonsAttribution') {
      label = l10n.creativeCommonsAttribution;
      desc = l10n.creativeCommonsAttributionDesc;
      icon = Icons.copyright_rounded;
      color = t.petrolTeal;
    } else if (id == 'creativeCommonsNonCommercial') {
      label = l10n.creativeCommonsNonCommercial;
      desc = l10n.creativeCommonsNonCommercialDesc;
      icon = Icons.copyright_rounded;
      color = t.statusDanger;
    }

    return FolioBentoCard(
      borderRadius: FolioMetrics.midRadius,
      padding: const EdgeInsets.all(16),
      backgroundColor: t.surfaceCard,
      borderColor: t.borderSubtle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 15),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  label.toUpperCase(),
                  style: FolioTypography.mono(
                    color: color,
                    letterSpacing: 0.6,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            desc,
            style: FolioTypography.body(
              fontSize: 12.5,
              color: t.inkSecondary,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetaChip(String label, Color bg, Color fg, FolioTokens t) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(FolioMetrics.innerRadius),
        border: Border.all(
          color: t.borderSubtle,
          width: FolioMetrics.hairline,
        ),
      ),
      child: Text(
        label,
        style: FolioTypography.mono(
          fontSize: 10.5,
          color: fg,
        ),
      ),
    );
  }
}

class _CharacterSquircleTile extends StatelessWidget {
  final String charName;
  final VoidCallback onTap;
  final FolioTokens t;
  final Color accent;

  const _CharacterSquircleTile({
    required this.charName,
    required this.onTap,
    required this.t,
    required this.accent,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();
        onTap();
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              color: t.surfaceCard,
              borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
              border: Border.all(
                color: accent.withValues(alpha: 0.55),
                width: FolioMetrics.hairline,
              ),
            ),
            child: Center(
              child: Text(
                charName.isNotEmpty ? charName[0].toUpperCase() : '?',
                style: FolioTypography.display(
                  color: t.inkPrimary,
                  fontSize: 19,
                ),
              ),
            ),
          ),
          const SizedBox(height: 6),
          SizedBox(
            width: 64,
            child: Text(
              charName,
              textAlign: TextAlign.center,
              style: FolioTypography.body(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: t.inkPrimary,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

