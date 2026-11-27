import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:codex_app/utils/category_helper.dart';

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
  State<StoryInformationSection> createState() => _StoryInformationSectionState();
}

class _StoryInformationSectionState extends State<StoryInformationSection> {
  bool _isSummaryExpanded = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = Theme.of(context).textTheme.bodyLarge?.color;
    final Color badgeAccent = widget.dominantColor ?? StoryInformationSection.luxuryGold;
    final bool isLongSummary = widget.summary.length > 180;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Author's Pinned Note (if provided)
          if (widget.authorNote != null && widget.authorNote!.trim().isNotEmpty) ...[
            Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isDark ? Colors.amber.withValues(alpha: 0.06) : Colors.amber.shade50.withValues(alpha: 0.7),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: Colors.amber.withValues(alpha: isDark ? 0.35 : 0.45),
                  width: 0.8,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.push_pin_rounded, color: Colors.amber, size: 14),
                      const SizedBox(width: 6),
                      Text(
                        l10n.authorsNoteUpper,
                        style: GoogleFonts.plusJakartaSans(
                          color: Colors.amber,
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.0,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.authorNote!.trim(),
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 12.5,
                      height: 1.5,
                      fontStyle: FontStyle.italic,
                      color: isDark ? Colors.white.withValues(alpha: 0.88) : const Color(0xFF2D251A),
                    ),
                  ),
                ],
              ),
            ),
          ],

          // High-Readability Frosted Glass Summary Card with Expand/Collapse
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: isDark ? Colors.white.withValues(alpha: 0.03) : Colors.black.withValues(alpha: 0.02),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: badgeAccent.withValues(alpha: isDark ? 0.25 : 0.4),
                width: 0.8,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.auto_stories_outlined, color: badgeAccent, size: 14),
                        const SizedBox(width: 6),
                        Text(
                          l10n.about.toUpperCase(),
                          style: GoogleFonts.plusJakartaSans(
                            color: badgeAccent,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.0,
                          ),
                        ),
                      ],
                    ),
                    if (isLongSummary)
                      GestureDetector(
                        onTap: () => setState(() => _isSummaryExpanded = !_isSummaryExpanded),
                        child: Row(
                          children: [
                            Text(
                              _isSummaryExpanded
                                  ? l10n.showLess
                                  : l10n.readMore,
                              style: GoogleFonts.plusJakartaSans(
                                color: badgeAccent,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Icon(
                              _isSummaryExpanded ? Icons.keyboard_arrow_up_rounded : Icons.keyboard_arrow_down_rounded,
                              color: badgeAccent,
                              size: 14,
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
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 13.5,
                      height: 1.6,
                      color: isDark ? Colors.white.withValues(alpha: 0.9) : const Color(0xFF1E1C24),
                    ),
                    textAlign: TextAlign.justify,
                  ),
                  secondChild: Text(
                    widget.summary,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 13.5,
                      height: 1.6,
                      color: isDark ? Colors.white.withValues(alpha: 0.9) : const Color(0xFF1E1C24),
                    ),
                    textAlign: TextAlign.justify,
                  ),
                  crossFadeState: _isSummaryExpanded || !isLongSummary
                      ? CrossFadeState.showSecond
                      : CrossFadeState.showFirst,
                  duration: const Duration(milliseconds: 250),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Story Vibes (Mood / Atmosphere Tags)
          _buildStoryVibes(badgeAccent, isDark, l10n),
          const SizedBox(height: 24),

          // Characters section with glowing glass medallions
          if (widget.mainCharacters.isNotEmpty) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  l10n.characters.toUpperCase(),
                  style: GoogleFonts.plusJakartaSans(
                    color: textColor?.withValues(alpha: 0.5),
                    fontWeight: FontWeight.bold,
                    fontSize: 11,
                    letterSpacing: 1.5,
                  ),
                ),
                Text(
                  l10n.charactersCountNoun(widget.mainCharacters.length),
                  style: GoogleFonts.plusJakartaSans(
                    color: textColor?.withValues(alpha: 0.35),
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            SizedBox(
              height: 86,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: widget.mainCharacters.length,
                separatorBuilder: (c, i) => const SizedBox(width: 18),
                itemBuilder: (context, idx) {
                  final charName = widget.mainCharacters[idx].toString();
                  final whisper = _getCharacterWhisper(charName, l10n.localeName);
                  
                  return _CharacterCircleAvatar(
                    charName: charName,
                    onTap: () => _showCharacterDetailSheet(context, charName, whisper, isDark),
                    isDark: isDark,
                    accent: badgeAccent,
                  );
                },
              ),
            ),
            const SizedBox(height: 24),
          ],

          const Divider(height: 1, thickness: 0.6, color: Colors.white24),
          const SizedBox(height: 24),

          // Tags & Genres
          Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.start,
            children: [
              if (widget.isMature)
                _buildMetaChip(l10n.adultWarning, Colors.red.withValues(alpha: 0.08), Colors.red),
              ...widget.categories.map((c) => _buildMetaChip(
                    CategoryHelper.getTranslatedCategory(context, c.toString()),
                    badgeAccent.withValues(alpha: 0.08),
                    badgeAccent,
                  )),
              if (widget.targetAudience != l10n.general &&
                  widget.targetAudience != 'Genel' &&
                  widget.targetAudience != 'General')
                _buildMetaChip(
                  widget.targetAudience,
                  isDark ? Colors.white.withValues(alpha: 0.05) : Colors.grey.withValues(alpha: 0.1),
                  textColor?.withValues(alpha: 0.7),
                ),
              ...widget.tags.map((t) => _buildMetaChip(
                    "#$t",
                    isDark ? Colors.white.withValues(alpha: 0.03) : Colors.grey.withValues(alpha: 0.05),
                    textColor?.withValues(alpha: 0.5),
                  )),
            ],
          ),
          const SizedBox(height: 24),

          const Divider(height: 1, thickness: 0.6, color: Colors.white24),
          const SizedBox(height: 20),

          // Copyright Details
          _buildCopyrightSection(context, widget.copyright, l10n, textColor, isDark),

          const SizedBox(height: 16),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              onPressed: widget.onExploreWorld,
              icon: Icon(Icons.public_rounded, size: 16, color: badgeAccent),
              label: Text(
                l10n.exploreStoryWorld,
                style: TextStyle(color: badgeAccent),
              ),
              style: TextButton.styleFrom(
                textStyle: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.bold, fontSize: 11),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStoryVibes(Color accent, bool isDark, AppLocalizations l10n) {
    // Determine vibes from tags or categories
    final List<String> detectedVibes = [];
    final allTerms = [
      ...widget.tags.map((t) => t.toString().toLowerCase()),
      ...widget.categories.map((c) => c.toString().toLowerCase()),
    ];

    if (allTerms.any((t) => t.contains('karanlık') || t.contains('dark') || t.contains('korku') || t.contains('gerilim'))) {
      detectedVibes.add("🕯️ ${l10n.vibeDarkAtmosphere}");
    }
    if (allTerms.any((t) => t.contains('zaman') || t.contains('time') || t.contains('geçmiş') || t.contains('gelecek'))) {
      detectedVibes.add("⏳ ${l10n.vibeTimeTravel}");
    }
    if (allTerms.any((t) => t.contains('aşk') || t.contains('romantik') || t.contains('love') || t.contains('duygu'))) {
      detectedVibes.add("❤️ ${l10n.vibeEmotionalDepth}");
    }
    if (allTerms.any((t) => t.contains('gizem') || t.contains('mystery') || t.contains('dedektif') || t.contains('sır'))) {
      detectedVibes.add("🔍 ${l10n.vibeMysteryIntrigue}");
    }
    if (allTerms.any((t) => t.contains('aksiyon') || t.contains('macera') || t.contains('action') || t.contains('savaş'))) {
      detectedVibes.add("⚡ ${l10n.vibeFastPaced}");
    }
    if (allTerms.any((t) => t.contains('fantastik') || t.contains('büyü') || t.contains('fantasy') || t.contains('mitoloji'))) {
      detectedVibes.add("✨ ${l10n.vibeEpicMagic}");
    }

    if (detectedVibes.isEmpty) {
      detectedVibes.add("📖 ${l10n.vibeImmersiveStory}");
      detectedVibes.add("✨ ${l10n.vibeUniqueWorld}");
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.storyVibesUpper,
          style: GoogleFonts.plusJakartaSans(
            color: (isDark ? Colors.white : Colors.black).withValues(alpha: 0.4),
            fontWeight: FontWeight.bold,
            fontSize: 10,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: detectedVibes.map((vibe) {
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
              decoration: BoxDecoration(
                color: isDark ? Colors.white.withValues(alpha: 0.04) : Colors.black.withValues(alpha: 0.03),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: accent.withValues(alpha: isDark ? 0.25 : 0.35),
                  width: 0.8,
                ),
              ),
              child: Text(
                vibe,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: isDark ? Colors.white.withValues(alpha: 0.88) : const Color(0xFF1E1C24),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  void _showCharacterDetailSheet(BuildContext context, String charName, String whisper, bool isDark) {
    final Color accent = widget.dominantColor ?? StoryInformationSection.luxuryGold;
    final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black54,
      isScrollControlled: true,
      builder: (context) {
        return BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
          child: Container(
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF0A0A10).withValues(alpha: 0.88) : const Color(0xFFFAF9F6).withValues(alpha: 0.95),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
              border: Border.all(
                color: accent.withValues(alpha: isDark ? 0.25 : 0.4),
                width: 0.8,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Top handle bar
                Container(
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                    color: isDark ? Colors.white24 : Colors.black12,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 28),
                
                // Medallion Avatar
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: accent.withValues(alpha: 0.3),
                        blurRadius: 16,
                      ),
                    ],
                    border: Border.all(color: accent, width: 1.2),
                    color: isDark ? Colors.white.withValues(alpha: 0.04) : const Color(0xFFFDFCF9),
                  ),
                  child: Center(
                    child: Text(
                      charName.isNotEmpty ? charName[0].toUpperCase() : '?',
                      style: GoogleFonts.plusJakartaSans(
                        color: isDark ? Colors.white : Colors.black87,
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                
                // Name
                Text(
                  charName,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
                const SizedBox(height: 20),
                
                // Thoughts box - Holographic Terminal
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: isDark ? Colors.white.withValues(alpha: 0.02) : const Color(0xFFF5F5FA),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: accent.withValues(alpha: 0.2),
                      width: 0.8,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.characterThoughtsUpper,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: accent,
                          letterSpacing: 1.0,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        whisper,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 13,
                          color: isDark ? Colors.white.withValues(alpha: 0.85) : Colors.black87,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                
                // Glowing modern button
                if (widget.onCharacterChatTap != null)
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                      widget.onCharacterChatTap!(charName);
                    },
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [accent, accent.withValues(alpha: 0.8)],
                        ),
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: accent.withValues(alpha: 0.3),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.auto_awesome, size: 14, color: Colors.white),
                          const SizedBox(width: 8),
                          Text(
                            "CODEX AI CHAT",
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              letterSpacing: 1.0,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildCopyrightSection(BuildContext context, String? id,
      AppLocalizations l10n, Color? textColor, bool isDark) {
    final l10n = AppLocalizations.of(context)!;
    String label = l10n.allRightsReserved;
    String desc = l10n.allRightsReservedDesc;
    IconData icon = Icons.copyright_rounded;
    final Color accent = widget.dominantColor ?? StoryInformationSection.luxuryGold;
    Color color = accent;

    if (id == 'publicDomain') {
        final l10n = AppLocalizations.of(context)!;
      label = l10n.publicDomain;
      desc = l10n.publicDomainDesc;
      icon = Icons.public_rounded;
      color = Colors.green;
    } else if (id == 'creativeCommonsAttribution') {
      label = l10n.creativeCommonsAttribution;
      desc = l10n.creativeCommonsAttributionDesc;
      icon = Icons.copyright_rounded;
      color = accent;
    } else if (id == 'creativeCommonsNonCommercial') {
      label = l10n.creativeCommonsNonCommercial;
      desc = l10n.creativeCommonsNonCommercialDesc;
      icon = Icons.copyright_rounded;
      color = Colors.redAccent;
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withValues(alpha: 0.02) : const Color(0xFFFDFCF9),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.25), width: 0.8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 14),
              const SizedBox(width: 8),
              Text(
                label.toUpperCase(),
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: color,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            desc,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 11,
              color: isDark ? Colors.white.withValues(alpha: 0.6) : Colors.black54,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetaChip(String label, Color bg, Color? text) {
    final Color accent = widget.dominantColor ?? StoryInformationSection.luxuryGold;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: accent.withOpacity(0.25), width: 0.8),
        color: bg,
      ),
      child: Text(
        label,
        style: GoogleFonts.plusJakartaSans(
          fontSize: 10,
          color: text?.withOpacity(0.85),
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  String _getCharacterWhisper(String charName, String locale) {
    final List<String> trWhispers = [
      "Burada her şey göründüğünden çok daha farklı...",
      "Sana anlatmam gereken büyük bir sırrım var... 🤫",
      "Karanlık yaklaşıyor, hazırlıklı olmalısın.",
      "Zaman daralıyor. Gerçeği bulabilecek miyiz?",
      "Geçmişin gölgeleri peşimizi bırakmıyor...",
      "Bana gerçekten güveniyor musun?",
    ];
    final List<String> enWhispers = [
      "Things are not as they seem around here...",
      "I have a deep secret to share with you... 🤫",
      "The darkness is closing in. Be ready.",
      "Time is running out. Can we find the truth?",
      "Shadows of the past won't let us go...",
      "Do you truly trust me?",
    ];
    final list = locale == 'tr' ? trWhispers : enWhispers;
    final int index = charName.hashCode.abs() % list.length;
    return list[index];
  }
}

class _CharacterCircleAvatar extends StatelessWidget {
  final String charName;
  final VoidCallback onTap;
  final bool isDark;
  final Color accent;

  const _CharacterCircleAvatar({
    required this.charName,
    required this.onTap,
    required this.isDark,
    required this.accent,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: accent.withOpacity(0.2),
                  blurRadius: 10,
                ),
              ],
              border: Border.all(
                color: accent.withOpacity(0.6),
                width: 1.0,
              ),
              color: isDark ? Colors.white.withOpacity(0.04) : Colors.black.withOpacity(0.02),
            ),
            child: Center(
              child: Text(
                charName.isNotEmpty ? charName[0].toUpperCase() : '?',
                style: GoogleFonts.plusJakartaSans(
                  color: isDark ? Colors.white.withOpacity(0.87) : Colors.black87,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
          const SizedBox(height: 6),
          SizedBox(
            width: 60,
            child: Text(
              charName,
              textAlign: TextAlign.center,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white.withOpacity(0.7) : Colors.black87,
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

