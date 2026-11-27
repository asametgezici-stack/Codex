import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../screens/search_screen.dart';
import '../../screens/story_detail_screen.dart';
import '../../screens/main_screen.dart';

/// Editorial magazine-style Daily Quote card connected to real-time Firestore
class CommunityQuoteCard extends StatelessWidget {
  const CommunityQuoteCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final String currentLang = Localizations.localeOf(context).languageCode.toLowerCase();

    return StreamBuilder<DocumentSnapshot>(
      stream: FirebaseFirestore.instance.collection('app_config').doc('daily_quote').snapshots(),
      builder: (context, snapshot) {
        // Defensive error handling: If Firestore rule error or network error, fallback gracefully
        if (snapshot.hasError) {
          return _buildCardContent(
            context: context,
            isDark: isDark,
            l10n: l10n,
            quoteText: l10n.quoteSampleText,
            authorName: l10n.quoteAuthor,
            storyTitle: l10n.quoteStory,
            storyId: null,
            coverUrl: null,
          );
        }

        final data = snapshot.data?.data() as Map<String, dynamic>?;

        // Multi-language resolution: Check device language, then 'en', then 'tr', then root
        final languages = data?['languages'] as Map<String, dynamic>?;
        Map<String, dynamic>? targetLangData;

        if (languages != null) {
          if (languages[currentLang] is Map<String, dynamic> &&
              (languages[currentLang]['quote'] != null && (languages[currentLang]['quote'] as String).trim().isNotEmpty)) {
            targetLangData = languages[currentLang] as Map<String, dynamic>;
          } else if (currentLang != 'en' &&
              languages['en'] is Map<String, dynamic> &&
              (languages['en']['quote'] != null && (languages['en']['quote'] as String).trim().isNotEmpty)) {
            targetLangData = languages['en'] as Map<String, dynamic>;
          } else if (currentLang != 'tr' &&
              languages['tr'] is Map<String, dynamic> &&
              (languages['tr']['quote'] != null && (languages['tr']['quote'] as String).trim().isNotEmpty)) {
            targetLangData = languages['tr'] as Map<String, dynamic>;
          }
        }

        final bool isLangActive = targetLangData != null
            ? (targetLangData['isActive'] ?? true)
            : (data?['isActive'] ?? true);

        // If explicitly set inactive by admin, hide the card
        if (!isLangActive) {
          return const SizedBox.shrink();
        }

        final String? rawQuote = targetLangData != null
            ? targetLangData['quote'] as String?
            : data?['quote'] as String?;

        final String quoteText = (rawQuote != null && rawQuote.trim().isNotEmpty)
            ? rawQuote.trim()
            : l10n.quoteSampleText;

        final rawAuthor = targetLangData != null
            ? targetLangData['author'] as String?
            : data?['author'] as String?;

        final String authorName = (rawAuthor != null && rawAuthor.trim().isNotEmpty)
            ? rawAuthor.trim()
            : l10n.quoteAuthor;

        final rawStory = targetLangData != null
            ? targetLangData['storyTitle'] as String?
            : data?['storyTitle'] as String?;

        final String storyTitle = (rawStory != null && rawStory.trim().isNotEmpty)
            ? rawStory.trim()
            : l10n.quoteStory;

        final String? storyId = targetLangData != null
            ? targetLangData['storyId'] as String?
            : data?['storyId'] as String?;

        final String? coverUrl = targetLangData != null
            ? targetLangData['coverUrl'] as String?
            : data?['coverUrl'] as String?;

        return _buildCardContent(
          context: context,
          isDark: isDark,
          l10n: l10n,
          quoteText: quoteText,
          authorName: authorName,
          storyTitle: storyTitle,
          storyId: storyId,
          coverUrl: coverUrl,
        );
      },
    );
  }

  Widget _buildCardContent({
    required BuildContext context,
    required bool isDark,
    required AppLocalizations l10n,
    required String quoteText,
    required String authorName,
    required String storyTitle,
    required String? storyId,
    required String? coverUrl,
  }) {
    void handleCardTap() {
      if (storyId != null && storyId.isNotEmpty) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (c) => StoryDetailScreen(
              storyTitle: storyTitle,
              imageUrl: coverUrl ?? '',
              storyId: storyId,
            ),
          ),
        );
      } else {
        final switched = MainScreen.switchTab(3);
        if (!switched) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (c) => const SearchScreen(),
            ),
          );
        }
      }
    }

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [
                  const Color(0xFF1F1A24),
                  const Color(0xFF141219),
                ]
              : [
                  const Color(0xFFFAF5FF),
                  const Color(0xFFF3E8FF),
                ],
        ),
        border: Border.all(
          color: const Color(0xFFFF9800).withValues(alpha: isDark ? 0.25 : 0.35),
          width: 1.0,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.25 : 0.06),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(22),
          onTap: handleCardTap,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Top Header Pill
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const Icon(
                              Icons.format_quote_rounded,
                              color: Color(0xFFFF9800),
                              size: 20,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              l10n.dailyQuoteTitle,
                              style: GoogleFonts.outfit(
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                                color: const Color(0xFFFF9800),
                                letterSpacing: 1.1,
                              ),
                            ),
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: (isDark ? Colors.white : Colors.black).withValues(alpha: 0.06),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            l10n.editorsChoice,
                            style: GoogleFonts.outfit(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: isDark ? Colors.white60 : Colors.black54,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // Main Quote Body
                    Text(
                      quoteText,
                      style: GoogleFonts.cormorantGaramond(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                        fontStyle: FontStyle.italic,
                        color: isDark ? Colors.white.withValues(alpha: 0.95) : Colors.black87,
                        height: 1.35,
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Author, Story and Action Footer
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                authorName,
                                style: GoogleFonts.outfit(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w700,
                                  color: isDark ? Colors.white : Colors.black87,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              Text(
                                storyTitle,
                                style: GoogleFonts.outfit(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w500,
                                  color: isDark ? Colors.white54 : Colors.black45,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 10),
                        GestureDetector(
                          onTap: handleCardTap,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFFFF9800), Color(0xFFFF6D00)],
                              ),
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFFFF9800).withValues(alpha: 0.35),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  l10n.explore,
                                  style: GoogleFonts.outfit(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                const Icon(
                                  Icons.arrow_forward_rounded,
                                  size: 13,
                                  color: Colors.white,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
