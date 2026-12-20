import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../data/literary_daily_quotes.dart';
import '../../screens/main_screen.dart';
import '../../screens/search_screen.dart';
import '../../screens/story_detail_screen.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_bento.dart';

class _ResolvedQuoteDisplay {
  final String quoteText;
  final String authorName;
  final String storyTitle;
  final String? storyId;
  final String? coverUrl;
  final bool isManualOverride;

  const _ResolvedQuoteDisplay({
    required this.quoteText,
    required this.authorName,
    required this.storyTitle,
    required this.storyId,
    required this.coverUrl,
    required this.isManualOverride,
  });
}

class _DailyQuoteCacheEntry {
  final Map<String, dynamic>? configData;
  final List<QueryDocumentSnapshot> poolDocs;
  final bool hasConfigError;

  const _DailyQuoteCacheEntry({
    required this.configData,
    required this.poolDocs,
    required this.hasConfigError,
  });
}

/// Editorial Kinetic Folio Daily Quote card backed by cached Firestore reads
/// (`app_config/daily_quote` and `daily_quotes`), supporting admin overrides and
/// automatic daily rotation across 7 literary quotes in all 60 app languages.
class CommunityQuoteCard extends StatefulWidget {
  const CommunityQuoteCard({super.key});

  @override
  State<CommunityQuoteCard> createState() => _CommunityQuoteCardState();
}

class _CommunityQuoteCardState extends State<CommunityQuoteCard> {
  static const Duration _cacheTtl = Duration(minutes: 30);
  static final Map<String, _DailyQuoteCacheEntry> _cacheByLang = {};
  static final Map<String, DateTime> _cacheAtByLang = {};
  static final Map<String, Future<_DailyQuoteCacheEntry>> _inFlightByLang = {};

  String? _loadedLang;
  Future<_DailyQuoteCacheEntry>? _quoteFuture;

  static Future<_DailyQuoteCacheEntry> _loadQuoteBundle(String lang) {
    final now = DateTime.now();
    final cached = _cacheByLang[lang];
    final cachedAt = _cacheAtByLang[lang];
    if (cached != null &&
        cachedAt != null &&
        now.difference(cachedAt) < _cacheTtl) {
      return Future.value(cached);
    }
    final existing = _inFlightByLang[lang];
    if (existing != null) return existing;

    final future = () async {
      Map<String, dynamic>? configData;
      bool hasConfigError = false;
      List<QueryDocumentSnapshot> poolDocs = const [];

      try {
        final results = await Future.wait([
          FirebaseFirestore.instance
              .collection('app_config')
              .doc('daily_quote')
              .get()
              .then<DocumentSnapshot<Map<String, dynamic>>?>((d) => d)
              .catchError((_) {
                hasConfigError = true;
                return null;
              }),
          FirebaseFirestore.instance
              .collection('daily_quotes')
              .where('language', isEqualTo: lang)
              .limit(30)
              .get()
              .then<QuerySnapshot<Map<String, dynamic>>?>((q) => q)
              .catchError((_) => null),
        ]);

        final configDoc = results[0] as DocumentSnapshot<Map<String, dynamic>>?;
        final poolSnap = results[1] as QuerySnapshot<Map<String, dynamic>>?;
        configData = configDoc?.data();
        poolDocs = poolSnap?.docs ?? const [];

        final entry = _DailyQuoteCacheEntry(
          configData: configData,
          poolDocs: poolDocs,
          hasConfigError: hasConfigError,
        );
        _cacheByLang[lang] = entry;
        _cacheAtByLang[lang] = DateTime.now();
        return entry;
      } finally {
        _inFlightByLang.remove(lang);
      }
    }();

    _inFlightByLang[lang] = future;
    return future;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final String currentLang =
        Localizations.localeOf(context).languageCode.toLowerCase();

    if (_loadedLang != currentLang || _quoteFuture == null) {
      _loadedLang = currentLang;
      _quoteFuture = _loadQuoteBundle(currentLang);
    }

    return FutureBuilder<_DailyQuoteCacheEntry>(
      future: _quoteFuture,
      builder: (context, snapshot) {
        final entry = snapshot.data;
        final resolved = _resolveQuote(
          l10n: l10n,
          currentLang: currentLang,
          configData: entry?.configData,
          poolDocs: entry?.poolDocs ?? const [],
          hasConfigError: entry?.hasConfigError ?? snapshot.hasError,
        );

        if (resolved == null) {
          return const SizedBox.shrink();
        }

        return _buildCardContent(
          context: context,
          l10n: l10n,
          resolved: resolved,
        );
      },
    );
  }

  _ResolvedQuoteDisplay? _resolveQuote({
    required AppLocalizations l10n,
    required String currentLang,
    required Map<String, dynamic>? configData,
    required List<QueryDocumentSnapshot> poolDocs,
    required bool hasConfigError,
  }) {
    if (!hasConfigError && configData != null) {
      final languages = configData['languages'] as Map<String, dynamic>?;
      final langConfig =
          (languages != null && languages[currentLang] is Map<String, dynamic>)
              ? languages[currentLang] as Map<String, dynamic>
              : null;

      final bool isLangActive = langConfig != null
          ? (langConfig['isActive'] ?? true) == true
          : ((configData['isActive'] ?? true) == true);
      if (!isLangActive) {
        return null;
      }

      // Check active Admin override for today or permanent pin
      final String todayKey = LiteraryDailyQuotes.todayDateKey();
      final Map<String, dynamic>? effectiveOverrideSource = langConfig ??
          ((currentLang == 'tr' &&
                  (configData['isPermanentPin'] == true ||
                      configData['overrideDate'] == todayKey))
              ? configData
              : null);

      if (effectiveOverrideSource != null) {
        final bool isPermPin = effectiveOverrideSource['isPermanentPin'] == true;
        final bool isTodayPin =
            effectiveOverrideSource['overrideDate'] == todayKey;
        final String? overrideQuote =
            effectiveOverrideSource['quote'] as String?;

        if ((isPermPin || isTodayPin) &&
            overrideQuote != null &&
            overrideQuote.trim().isNotEmpty) {
          final rawAuthor = effectiveOverrideSource['author'] as String?;
          final rawStory = effectiveOverrideSource['storyTitle'] as String?;
          return _ResolvedQuoteDisplay(
            quoteText: overrideQuote.trim(),
            authorName: (rawAuthor != null && rawAuthor.trim().isNotEmpty)
                ? rawAuthor.trim()
                : l10n.quoteAuthor,
            storyTitle: (rawStory != null && rawStory.trim().isNotEmpty)
                ? rawStory.trim()
                : l10n.quoteStory,
            storyId: effectiveOverrideSource['storyId'] as String?,
            coverUrl: effectiveOverrideSource['coverUrl'] as String?,
            isManualOverride: true,
          );
        }
      }
    }

    // Automatic daily rotation mode: merge Firestore pool + 7 built-in novel quotes
    final sortedDocs = List<QueryDocumentSnapshot>.from(poolDocs);
    sortedDocs.sort((a, b) {
      final da = a.data() as Map<String, dynamic>;
      final db = b.data() as Map<String, dynamic>;
      final oa = (da['sortOrder'] as num?)?.toInt();
      final ob = (db['sortOrder'] as num?)?.toInt();
      if (oa != null && ob != null && oa != ob) return oa.compareTo(ob);
      final ta = (da['createdAt'] as Timestamp?)?.millisecondsSinceEpoch;
      final tb = (db['createdAt'] as Timestamp?)?.millisecondsSinceEpoch;
      if (ta != null && tb != null && ta != tb) return ta.compareTo(tb);
      return a.id.compareTo(b.id);
    });

    final List<_ResolvedQuoteDisplay> candidates = [];
    final Set<String> seenNormalizedQuotes = {};

    for (final doc in sortedDocs) {
      final d = doc.data() as Map<String, dynamic>;
      final q = (d['quote'] as String?)?.trim() ?? '';
      if (q.isEmpty) continue;
      seenNormalizedQuotes.add(q.toLowerCase());
      candidates.add(
        _ResolvedQuoteDisplay(
          quoteText: q,
          authorName: ((d['author'] as String?)?.trim().isNotEmpty == true)
              ? (d['author'] as String).trim()
              : l10n.quoteAuthor,
          storyTitle: ((d['storyTitle'] as String?)?.trim().isNotEmpty == true)
              ? (d['storyTitle'] as String).trim()
              : l10n.quoteStory,
          storyId: d['storyId'] as String?,
          coverUrl: d['coverUrl'] as String?,
          isManualOverride: false,
        ),
      );
    }

    final languagesMap = configData?['languages'] as Map<String, dynamic>?;
    final langCfg = (languagesMap != null &&
            languagesMap[currentLang] is Map<String, dynamic>)
        ? languagesMap[currentLang] as Map<String, dynamic>
        : null;
    final bool useOnlyFirestore =
        langCfg?['useOnlyCustomPool'] == true && candidates.isNotEmpty;

    if (!useOnlyFirestore) {
      for (final builtIn
          in LiteraryDailyQuotes.quotesForLanguage(currentLang)) {
        final norm = builtIn.quote.trim().toLowerCase();
        if (!seenNormalizedQuotes.contains(norm)) {
          seenNormalizedQuotes.add(norm);
          candidates.add(
            _ResolvedQuoteDisplay(
              quoteText: builtIn.quote,
              authorName: builtIn.author,
              storyTitle: builtIn.storyTitle,
              storyId: null,
              coverUrl: null,
              isManualOverride: false,
            ),
          );
        }
      }
    }

    if (candidates.isEmpty) {
      final fallback = LiteraryDailyQuotes.quoteForDay(currentLang);
      return _ResolvedQuoteDisplay(
        quoteText: fallback.quote,
        authorName: fallback.author,
        storyTitle: fallback.storyTitle,
        storyId: null,
        coverUrl: null,
        isManualOverride: false,
      );
    }

    final int idx = LiteraryDailyQuotes.currentDaySeed() % candidates.length;
    return candidates[idx];
  }

  Widget _buildCardContent({
    required BuildContext context,
    required AppLocalizations l10n,
    required _ResolvedQuoteDisplay resolved,
  }) {
    final t = context.folio;

    void handleCardTap() {
      HapticFeedback.selectionClick();
      if (resolved.storyId != null && resolved.storyId!.isNotEmpty) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (c) => StoryDetailScreen(
              storyTitle: resolved.storyTitle,
              imageUrl: resolved.coverUrl ?? '',
              storyId: resolved.storyId!,
            ),
          ),
        );
      } else {
        final switched = MainScreen.switchTab(3);
        if (!switched) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (c) => const SearchScreen()),
          );
        }
      }
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: FolioBentoCard(
        onTap: handleCardTap,
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                FolioMonoBadge(
                  label: folioUpper(context, l10n.dailyQuoteTitle),
                  icon: Icons.format_quote_rounded,
                  backgroundColor: t.signalCoral.withValues(alpha: 0.14),
                  textColor: t.signalCoral,
                  borderColor: t.signalCoral.withValues(alpha: 0.35),
                  fontSize: 9.5,
                ),
                const Spacer(),
                FolioMonoBadge(
                  label: folioUpper(context, l10n.editorsChoice),
                  fontSize: 9,
                ),
              ],
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.only(left: 12),
              decoration: BoxDecoration(
                border: Border(
                  left: BorderSide(color: t.signalCoral, width: 2.5),
                ),
              ),
              child: Text(
                resolved.quoteText,
                style: GoogleFonts.merriweather(
                  fontSize: 15.5,
                  fontWeight: FontWeight.w500,
                  fontStyle: FontStyle.italic,
                  color: t.inkPrimary,
                  height: 1.5,
                ),
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        resolved.authorName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: FolioTypography.display(
                          color: t.inkPrimary,
                          fontSize: 13.5,
                          letterSpacing: -0.2,
                        ),
                      ),
                      Text(
                        resolved.storyTitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: FolioTypography.body(
                          color: t.inkSecondary,
                          fontSize: 11.5,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 11,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: t.contrastBlock,
                    borderRadius:
                        BorderRadius.circular(FolioMetrics.innerRadius + 2),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        l10n.explore,
                        style: FolioTypography.mono(
                          color: t.contrastInk,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Icon(
                        Icons.arrow_forward_rounded,
                        size: 13,
                        color: t.signalCoral,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
