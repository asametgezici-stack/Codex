import 'dart:io';
import 'dart:ui' as ui;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../services/channel_service.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/auth/login_dialog.dart';
import '../widgets/common/codex_cached_image.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/teaser/friend_selection_sheet.dart';

/// Safely try GoogleFonts.getFont; fall back to plain TextStyle for system fonts.
TextStyle _safeGoogleFont(
  String family, {
  double? fontSize,
  Color? color,
  FontWeight? fontWeight,
  double? height,
  FontStyle? fontStyle,
}) {
  try {
    return GoogleFonts.getFont(
      family,
      fontSize: fontSize,
      color: color,
      fontWeight: fontWeight,
      height: height,
      fontStyle: fontStyle,
    );
  } catch (_) {
    return TextStyle(
      fontFamily: family,
      fontSize: fontSize,
      color: color,
      fontWeight: fontWeight,
      height: height,
      fontStyle: fontStyle,
    );
  }
}

enum _QuoteAspectRatio {
  story9x16('9:16', 9 / 16),
  portrait4x5('4:5', 4 / 5),
  square1x1('1:1', 1.0);

  final String label;
  final double ratio;
  const _QuoteAspectRatio(this.label, this.ratio);
}

class QuoteStudioScreen extends StatefulWidget {
  final String quote;
  final String storyTitle;
  final String authorName;
  final String? coverUrl;
  final String? storyId;

  const QuoteStudioScreen({
    super.key,
    this.quote = '',
    this.storyTitle = '',
    this.authorName = '',
    this.coverUrl,
    this.storyId,
  });

  @override
  State<QuoteStudioScreen> createState() => _QuoteStudioScreenState();
}

class _QuoteStudioScreenState extends State<QuoteStudioScreen> {
  final GlobalKey _cardKey = GlobalKey();
  int _selectedTemplate = 1; // Obsidian nocturnal default
  int _selectedFont = 2; // Playfair Display default
  _QuoteAspectRatio _aspectRatio = _QuoteAspectRatio.story9x16;

  late String _quote;
  late String _storyTitle;
  late String _authorName;
  String? _storyId;
  String? _coverUrl;
  bool _useBlurredCover = false;
  bool _showWatermarkBadge = true;
  bool _initializedDefaults = false;

  bool _publishingCody = false;
  bool _savingPng = false;
  bool _unlockingPack = false;

  // Session-cached story search pools (max 25 reads per tab, lazy-loaded)
  List<Map<String, dynamic>>? _cachedAllStories;
  List<Map<String, dynamic>>? _cachedMyStories;

  // Unlocked premium quote_pack IDs from users/{uid}.unlockedQuotePacks
  Set<String> _unlockedQuotePacks = {};

  final List<String> _fonts = [
    'Merriweather',
    'Outfit',
    'Playfair Display',
    'Lora',
    'Raleway',
    'Cormorant Garamond',
  ];

  /// Includes standard templates + 4 premium unlockable nocturnal quote_packs
  /// mapped directly to `QUOTE_PACKS` in `functions/ecosystem_studio.js`.
  List<_QuoteTemplate> get _templates => [
        const _QuoteTemplate(
          name: 'Editorial',
          bgColors: [Color(0xFFFAF7F0)],
          textColor: Color(0xFF181816),
          subtitleColor: Color(0xFF6B6A64),
          isLightSurface: true,
        ),
        const _QuoteTemplate(
          name: 'Obsidian',
          bgColors: [Color(0xFF0E1017), Color(0xFF1C2029)],
          textColor: Color(0xFFFAF7F2),
          subtitleColor: Color(0xFFA0A4AD),
        ),
        const _QuoteTemplate(
          name: 'Burgundy Folio',
          bgColors: [Color(0xFF2B1018), Color(0xFF561D2C)],
          textColor: Color(0xFFFDF7F0),
          subtitleColor: Color(0xFFE0B4A4),
        ),
        const _QuoteTemplate(
          name: 'Sunset',
          bgColors: [Color(0xFFC23B1F), Color(0xFFE6833A)],
          textColor: Colors.white,
          subtitleColor: Color(0xFFFFE4CE),
        ),
        const _QuoteTemplate(
          name: 'Petrol',
          bgColors: [Color(0xFF0E3D4F), Color(0xFF17667A)],
          textColor: Color(0xFFF2F8FA),
          subtitleColor: Color(0xFF9AD0DC),
        ),
        const _QuoteTemplate(
          name: 'Forest',
          bgColors: [Color(0xFF153226), Color(0xFF265440)],
          textColor: Color(0xFFF1F7F3),
          subtitleColor: Color(0xFFA9D3BE),
        ),
        const _QuoteTemplate(
          name: 'Parchment',
          bgColors: [Color(0xFFF8F4EA), Color(0xFFEAE1CD)],
          textColor: Color(0xFF3A2416),
          subtitleColor: Color(0xFF70503C),
          isLightSurface: true,
        ),
        const _QuoteTemplate(
          name: 'Midnight Velvet',
          bgColors: [Color(0xFF161326), Color(0xFF2B234A)],
          textColor: Color(0xFFF4EFE6),
          subtitleColor: Color(0xFFD9B26F),
        ),
        const _QuoteTemplate(
          name: 'Dusty Rose',
          bgColors: [Color(0xFF421C2D), Color(0xFF7B3854)],
          textColor: Color(0xFFFFF5F8),
          subtitleColor: Color(0xFFF2C2D4),
        ),
        const _QuoteTemplate(
          name: 'Polaroid',
          bgColors: [Colors.white],
          textColor: Color(0xFF1A1A1A),
          subtitleColor: Color(0xFF6D6D6D),
          isLightSurface: true,
          isPolaroid: true,
        ),
        // --- Premium Unlockable Nocturnal Theme Packs (quote_pack) ---
        const _QuoteTemplate(
          name: 'Obsidian Gold Foil',
          bgColors: [Color(0xFF090A0F), Color(0xFF1F1910)],
          textColor: Color(0xFFFAF7F2),
          subtitleColor: Color(0xFFE5B96B),
          packId: 'gothic_ink',
          coinPrice: 15,
          accentBorderColor: Color(0xFFE5B96B),
        ),
        const _QuoteTemplate(
          name: 'Astral Ink',
          bgColors: [Color(0xFF090C1C), Color(0xFF1E153B)],
          textColor: Color(0xFFF3F5FF),
          subtitleColor: Color(0xFFA78BFA),
          packId: 'cyber_noir',
          coinPrice: 15,
          accentBorderColor: Color(0xFFA78BFA),
        ),
        const _QuoteTemplate(
          name: 'Ottoman Manuscript',
          bgColors: [Color(0xFF1B110B), Color(0xFF3D2314)],
          textColor: Color(0xFFFDF6E9),
          subtitleColor: Color(0xFFE8A849),
          packId: 'ottoman_manuscript',
          coinPrice: 20,
          accentBorderColor: Color(0xFFE8A849),
        ),
        const _QuoteTemplate(
          name: 'Autumn Library',
          bgColors: [Color(0xFF1F130E), Color(0xFF4A2315)],
          textColor: Color(0xFFFAF1E4),
          subtitleColor: Color(0xFFF97316),
          packId: 'autumn_library',
          coinPrice: 25,
          accentBorderColor: Color(0xFFF97316),
        ),
      ];

  @override
  void initState() {
    super.initState();
    _quote = widget.quote;
    _storyTitle = widget.storyTitle;
    _authorName = widget.authorName;
    _storyId = widget.storyId;
    _coverUrl = widget.coverUrl;
    _loadUnlockedQuotePacks();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initializedDefaults) {
      final l10n = AppLocalizations.of(context)!;
      if (_quote.trim().isEmpty) _quote = l10n.webQuoteDefaultText;
      if (_storyTitle.trim().isEmpty) {
        _storyTitle = l10n.webQuoteDefaultStoryTitle;
      }
      if (_authorName.trim().isEmpty) {
        _authorName =
            FirebaseAuth.instance.currentUser?.displayName ?? l10n.author;
      }
      _initializedDefaults = true;
    }
  }

  Future<void> _loadUnlockedQuotePacks() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;
    try {
      final snap =
          await FirebaseFirestore.instance.collection('users').doc(uid).get();
      final raw = snap.data()?['unlockedQuotePacks'];
      if (raw is List && mounted) {
        setState(() {
          _unlockedQuotePacks = raw.map((e) => e.toString()).toSet();
        });
      }
    } catch (_) {}
  }

  bool _isTemplateUnlocked(_QuoteTemplate tmpl) {
    if (tmpl.packId == null) return true;
    return _unlockedQuotePacks.contains(tmpl.packId);
  }

  String _colorToHex(Color c) {
    final argb = c.toARGB32();
    return '#${(argb & 0xFFFFFF).toRadixString(16).padLeft(6, '0').toUpperCase()}';
  }

  /// Parses `*highlighted*` inline accents into luminous Codex Orange `#F97316`
  /// (or Burnt Amber `#EA580C` on light card surfaces for high contrast).
  List<InlineSpan> _buildHighlightedQuoteSpans(
    String rawText,
    TextStyle baseStyle,
    bool isLightBg,
  ) {
    final highlightColor =
        isLightBg ? const Color(0xFFEA580C) : const Color(0xFFF97316);
    final displayText =
        rawText.length > 300 ? '${rawText.substring(0, 300)}...' : rawText;
    final regex = RegExp(r'\*([^*]+)\*');
    final spans = <InlineSpan>[const TextSpan(text: '“')];

    var cursor = 0;
    for (final match in regex.allMatches(displayText)) {
      if (match.start > cursor) {
        spans.add(
          TextSpan(text: displayText.substring(cursor, match.start)),
        );
      }
      final inner = match.group(1) ?? '';
      spans.add(
        TextSpan(
          text: inner,
          style: baseStyle.copyWith(
            color: highlightColor,
            fontWeight: FontWeight.w800,
            decoration: TextDecoration.underline,
            decorationColor: highlightColor.withValues(alpha: 0.45),
            decorationThickness: 1.5,
          ),
        ),
      );
      cursor = match.end;
    }
    if (cursor < displayText.length) {
      spans.add(TextSpan(text: displayText.substring(cursor)));
    }
    spans.add(const TextSpan(text: '”'));
    return spans;
  }

  String _foldSearch(String input) {
    return input
        .replaceAll('İ', 'i')
        .replaceAll('I', 'ı')
        .toLowerCase()
        .replaceAll('\u0307', '')
        .replaceAll('ı', 'i')
        .replaceAll('ş', 's')
        .replaceAll('ğ', 'g')
        .replaceAll('ü', 'u')
        .replaceAll('ö', 'o')
        .replaceAll('ç', 'c')
        .trim();
  }

  /// BILLING-SAFE: Single one-shot `limit(25)` query per tab (lazy-loaded & session-cached).
  /// Replaces the old 120-doc fan-out (`limit(80)` + `limit(40)`).
  Future<void> _openStorySearchSheet() async {
    final l10n = AppLocalizations.of(context)!;
    final folio = context.folio;
    final uid = FirebaseAuth.instance.currentUser?.uid ?? '';

    List<Map<String, dynamic>> allStories = _cachedAllStories ?? [];
    List<Map<String, dynamic>> myStories = _cachedMyStories ?? [];
    bool loadingAll = _cachedAllStories == null;
    bool loadingMine = false;
    String activeTab = 'all'; // 'all' | 'mine'
    String searchText = '';
    bool didFetchAll = _cachedAllStories != null;
    bool didFetchMine = _cachedMyStories != null;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setModalState) {
            if (!didFetchAll) {
              didFetchAll = true;
              FirebaseFirestore.instance
                  .collection('stories')
                  .where('isPublished', isEqualTo: true)
                  .orderBy('stats.views', descending: true)
                  .limit(25)
                  .get()
                  .catchError((_) => FirebaseFirestore.instance
                      .collection('stories')
                      .where('isPublished', isEqualTo: true)
                      .limit(25)
                      .get())
                  .then((snap) {
                final pub = snap.docs
                    .map((d) {
                      final m = Map<String, dynamic>.from(d.data());
                      m['id'] = d.id;
                      return m;
                    })
                    .where((m) => m['isMature'] != true)
                    .toList();
                _cachedAllStories = pub;
                if (ctx.mounted) {
                  setModalState(() {
                    allStories = pub;
                    loadingAll = false;
                  });
                }
              }).catchError((_) {
                if (ctx.mounted) setModalState(() => loadingAll = false);
              });
            }

            void ensureMyStoriesLoaded() {
              if (didFetchMine || uid.isEmpty) return;
              didFetchMine = true;
              setModalState(() => loadingMine = true);
              FirebaseFirestore.instance
                  .collection('stories')
                  .where('authorId', isEqualTo: uid)
                  .limit(25)
                  .get()
                  .then((snap) {
                final mine = snap.docs.map((d) {
                  final m = Map<String, dynamic>.from(d.data());
                  m['id'] = d.id;
                  return m;
                }).toList();
                _cachedMyStories = mine;
                if (ctx.mounted) {
                  setModalState(() {
                    myStories = mine;
                    loadingMine = false;
                  });
                }
              }).catchError((_) {
                if (ctx.mounted) setModalState(() => loadingMine = false);
              });
            }

            final bool isLoading =
                activeTab == 'mine' ? loadingMine : loadingAll;
            final source = activeTab == 'mine' ? myStories : allStories;
            final qFold = _foldSearch(searchText);
            final filtered = qFold.isEmpty
                ? source
                : source.where((m) {
                    final tStr = _foldSearch((m['title'] ?? '').toString());
                    final aStr =
                        _foldSearch((m['authorName'] ?? '').toString());
                    return tStr.contains(qFold) || aStr.contains(qFold);
                  }).toList();

            return Container(
              height: MediaQuery.of(ctx).size.height * 0.78,
              decoration: BoxDecoration(
                color: folio.surfaceCard,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(FolioMetrics.outerRadius),
                ),
                border: Border.all(color: folio.borderSubtle),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 10),
                  Container(
                    width: 42,
                    height: 4,
                    decoration: BoxDecoration(
                      color: folio.borderSubtle,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(18, 14, 18, 10),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            l10n.quoteStudioSearchStoryLabel,
                            style: FolioTypography.display(
                              fontSize: 17,
                              color: folio.inkPrimary,
                            ),
                          ),
                        ),
                        IconButton(
                          icon:
                              Icon(Icons.close_rounded, color: folio.inkMuted),
                          onPressed: () => Navigator.pop(ctx),
                        ),
                      ],
                    ),
                  ),
                  if (uid.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      child: Row(
                        children: [
                          Expanded(
                            child: _sheetTabPill(
                              folio: folio,
                              label: l10n.quoteStudioAllStoriesTab,
                              selected: activeTab == 'all',
                              onTap: () =>
                                  setModalState(() => activeTab = 'all'),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: _sheetTabPill(
                              folio: folio,
                              label: didFetchMine
                                  ? '${l10n.quoteStudioMyStoriesTab} (${myStories.length})'
                                  : l10n.quoteStudioMyStoriesTab,
                              selected: activeTab == 'mine',
                              onTap: () {
                                setModalState(() => activeTab = 'mine');
                                ensureMyStoriesLoaded();
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(18, 10, 18, 10),
                    child: Container(
                      decoration: BoxDecoration(
                        color: folio.bgCanvas,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: folio.borderSubtle),
                      ),
                      child: TextField(
                        onChanged: (v) => setModalState(() => searchText = v),
                        style: FolioTypography.body(
                          color: folio.inkPrimary,
                          fontSize: 14,
                        ),
                        decoration: InputDecoration(
                          hintText: l10n.quoteStudioSearchPlaceholder,
                          hintStyle: FolioTypography.body(
                            color: folio.inkMuted,
                            fontSize: 13,
                          ),
                          prefixIcon: Icon(
                            Icons.search_rounded,
                            color: folio.signalCoral,
                            size: 19,
                          ),
                          border: InputBorder.none,
                          contentPadding:
                              const EdgeInsets.symmetric(vertical: 12),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: isLoading
                        ? Center(
                            child: CircularProgressIndicator(
                              color: folio.signalCoral,
                            ),
                          )
                        : filtered.isEmpty
                            ? Center(
                                child: Text(
                                  l10n.quoteStudioNoStoriesMatch,
                                  style: FolioTypography.body(
                                    color: folio.inkMuted,
                                  ),
                                ),
                              )
                            : ListView.separated(
                                padding:
                                    const EdgeInsets.fromLTRB(18, 4, 18, 24),
                                itemCount: filtered.length,
                                separatorBuilder: (_, __) =>
                                    const SizedBox(height: 8),
                                itemBuilder: (_, i) {
                                  final item = filtered[i];
                                  final id = (item['id'] ?? '').toString();
                                  final title =
                                      (item['title'] ?? '').toString();
                                  final author =
                                      (item['authorName'] ?? '').toString();
                                  final cover =
                                      (item['coverUrl'] ?? item['img'] ?? '')
                                          .toString();
                                  return FolioBentoCard(
                                    padding: const EdgeInsets.all(10),
                                    borderRadius: 14,
                                    onTap: () {
                                      setState(() {
                                        _storyId = id;
                                        _storyTitle = title;
                                        if (author.isNotEmpty) {
                                          _authorName = author;
                                        }
                                        _coverUrl =
                                            cover.isNotEmpty ? cover : null;
                                        if (_coverUrl == null) {
                                          _useBlurredCover = false;
                                        }
                                      });
                                      Navigator.pop(ctx);
                                    },
                                    child: Row(
                                      children: [
                                        ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(8),
                                          child: SizedBox(
                                            width: 40,
                                            height: 56,
                                            child: cover.isNotEmpty
                                                ? CodexCachedImage(
                                                    imageUrl: cover,
                                                    fit: BoxFit.cover,
                                                  )
                                                : Container(
                                                    color:
                                                        folio.surfaceElevated,
                                                    child: Icon(
                                                      Icons.menu_book_rounded,
                                                      size: 18,
                                                      color: folio.signalCoral,
                                                    ),
                                                  ),
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                title,
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: FolioTypography.display(
                                                  fontSize: 14,
                                                  color: folio.inkPrimary,
                                                ),
                                              ),
                                              if (author.isNotEmpty) ...[
                                                const SizedBox(height: 2),
                                                Text(
                                                  author,
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: FolioTypography.body(
                                                    fontSize: 12,
                                                    color: folio.inkSecondary,
                                                  ),
                                                ),
                                              ],
                                            ],
                                          ),
                                        ),
                                        Icon(
                                          Icons.check_circle_outline_rounded,
                                          size: 18,
                                          color: folio.signalCoral,
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _sheetTabPill({
    required FolioTokens folio,
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: selected ? folio.signalCoral : folio.bgCanvas,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: selected ? Colors.transparent : folio.borderSubtle,
          ),
        ),
        child: Center(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: FolioTypography.body(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: selected ? Colors.white : folio.inkSecondary,
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _openQuoteEditorDialog() async {
    final l10n = AppLocalizations.of(context)!;
    final folio = context.folio;
    final quoteCtrl = TextEditingController(text: _quote);
    final titleCtrl = TextEditingController(text: _storyTitle);
    final authorCtrl = TextEditingController(text: _authorName);

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
        child: Container(
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 22),
          decoration: BoxDecoration(
            color: folio.surfaceCard,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(FolioMetrics.outerRadius),
            ),
            border: Border.all(color: folio.borderSubtle),
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        l10n.quoteStudioTitle,
                        style: FolioTypography.display(
                          fontSize: 17,
                          color: folio.inkPrimary,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF97316).withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color:
                              const Color(0xFFF97316).withValues(alpha: 0.35),
                        ),
                      ),
                      child: Text(
                        '*accent*',
                        style: FolioTypography.mono(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFFF97316),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: quoteCtrl,
                  maxLines: 4,
                  maxLength: 300,
                  style: FolioTypography.body(color: folio.inkPrimary),
                  decoration: InputDecoration(
                    labelText: l10n.webQuoteTextUpper,
                    hintText: l10n.webQuoteInputPlaceholder,
                    filled: true,
                    fillColor: folio.bgCanvas,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: titleCtrl,
                  style: FolioTypography.body(color: folio.inkPrimary),
                  decoration: InputDecoration(
                    labelText: l10n.quoteStudioSelectedStory,
                    filled: true,
                    fillColor: folio.bgCanvas,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: authorCtrl,
                  style: FolioTypography.body(color: folio.inkPrimary),
                  decoration: InputDecoration(
                    labelText: l10n.webAuthorNameLabel,
                    filled: true,
                    fillColor: folio.bgCanvas,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  child: FolioTactileButton(
                    label: l10n.save,
                    variant: FolioButtonVariant.primaryCoral,
                    onPressed: () {
                      setState(() {
                        if (quoteCtrl.text.trim().isNotEmpty) {
                          _quote = quoteCtrl.text.trim();
                        }
                        if (titleCtrl.text.trim().isNotEmpty) {
                          _storyTitle = titleCtrl.text.trim();
                        }
                        if (authorCtrl.text.trim().isNotEmpty) {
                          _authorName = authorCtrl.text.trim();
                        }
                      });
                      Navigator.pop(ctx);
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _showUnlockThemeSheet(int templateIndex) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      await LoginDialog.show(context);
      return;
    }
    final tmpl = _templates[templateIndex];
    final packId = tmpl.packId;
    if (packId == null) return;

    final l10n = AppLocalizations.of(context)!;
    final folio = context.folio;

    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => Container(
          padding: EdgeInsets.fromLTRB(
            20,
            14,
            20,
            MediaQuery.of(ctx).padding.bottom + 20,
          ),
          decoration: BoxDecoration(
            color: folio.surfaceCard,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(FolioMetrics.outerRadius),
            ),
            border: Border.all(color: folio.borderSubtle),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: folio.borderSubtle,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 16),
              Container(
                height: 82,
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: tmpl.bgColors,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: tmpl.accentBorderColor ?? folio.signalCoral,
                    width: 1.5,
                  ),
                ),
                alignment: Alignment.center,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      tmpl.name,
                      style: FolioTypography.display(
                        color: tmpl.textColor,
                        fontSize: 18,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${tmpl.coinPrice} ${l10n.coin}',
                      style: FolioTypography.mono(
                        color: tmpl.subtitleColor,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FolioTactileButton(
                  label: l10n.coincostCoinIleKilidi(tmpl.coinPrice.toString()),
                  leadingIcon: Icons.auto_awesome_rounded,
                  variant: FolioButtonVariant.primaryCoral,
                  phase: _unlockingPack
                      ? FolioButtonPhase.loading
                      : FolioButtonPhase.idle,
                  onPressed: _unlockingPack
                      ? null
                      : () async {
                          setModalState(() => _unlockingPack = true);
                          setState(() => _unlockingPack = true);
                          try {
                            final res = await FirebaseFunctions.instanceFor(
                              region: 'us-central1',
                            ).httpsCallable('purchaseGrowthItem').call({
                              'itemType': 'quote_pack',
                              'itemId': packId,
                              'packId': packId,
                            });
                            final data = (res.data as Map?) ?? {};
                            if (!mounted) return;
                            if (data['success'] == true) {
                              setState(() {
                                _unlockedQuotePacks.add(packId);
                                _selectedTemplate = templateIndex;
                              });
                              if (ctx.mounted) Navigator.pop(ctx);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    '${tmpl.name} — ${l10n.unlock} ✨',
                                  ),
                                  backgroundColor: folio.statusSuccess,
                                ),
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(l10n.insufficientCoins),
                                  backgroundColor: folio.statusWarning,
                                ),
                              );
                            }
                          } catch (e) {
                            if (mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(l10n.error(e.toString())),
                                  backgroundColor: folio.statusDanger,
                                ),
                              );
                            }
                          } finally {
                            if (ctx.mounted) {
                              setModalState(() => _unlockingPack = false);
                            }
                            if (mounted) {
                              setState(() => _unlockingPack = false);
                            }
                          }
                        },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// One-click publish directly to Cody's (`story_teasers` collection).
  Future<void> _postAsCodys() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      await LoginDialog.show(context);
      return;
    }
    if (_publishingCody) return;
    final cleanText = _quote.trim();
    if (cleanText.isEmpty) return;

    final l10n = AppLocalizations.of(context)!;
    final folio = context.folio;
    setState(() => _publishingCody = true);

    try {
      final tmpl = _templates[_selectedTemplate];
      final gradientHex = tmpl.bgColors.length > 1
          ? tmpl.bgColors.map(_colorToHex).toList()
          : [_colorToHex(tmpl.bgColors.first), '#0E1017'];

      final displayAuthor =
          (user.displayName ?? '').trim().isNotEmpty ? user.displayName! : l10n.unknown;

      await FirebaseFirestore.instance.collection('story_teasers').add({
        if ((_storyId ?? '').isNotEmpty) 'storyId': _storyId,
        'storyTitle': _storyTitle.trim(),
        'authorId': user.uid,
        'authorName': displayAuthor,
        'authorPic': user.photoURL,
        'storyAuthorName': _authorName.trim().isNotEmpty
            ? _authorName.trim()
            : displayAuthor,
        'teaserText': cleanText,
        'backgroundImageUrl':
            (_useBlurredCover && (_coverUrl ?? '').isNotEmpty)
                ? _coverUrl
                : null,
        'gradientColors': gradientHex,
        'aspectRatio': _aspectRatio.label,
        'likesCount': 0,
        'viewsCount': 0,
        'isPublished': true,
        'createdAt': FieldValue.serverTimestamp(),
      });

      if (!mounted) return;
      HapticFeedback.mediumImpact();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.codysBasariylaYayinlandi),
          backgroundColor: folio.statusSuccess,
        ),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.error(e.toString())),
            backgroundColor: folio.statusDanger,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _publishingCody = false);
    }
  }

  /// Send Quote Card to a Book Club or a Friend (with minor safety enforcement).
  Future<void> _openSendToClubOrFriendSheet() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      await LoginDialog.show(context);
      return;
    }
    final l10n = AppLocalizations.of(context)!;
    final folio = context.folio;

    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        padding: EdgeInsets.fromLTRB(
          18,
          14,
          18,
          MediaQuery.of(ctx).padding.bottom + 18,
        ),
        decoration: BoxDecoration(
          color: folio.surfaceCard,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(FolioMetrics.outerRadius),
          ),
          border: Border.all(color: folio.borderSubtle),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 38,
              height: 4,
              decoration: BoxDecoration(
                color: folio.borderSubtle,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 14),
            Text(
              l10n.shareQuote,
              style: FolioTypography.display(
                fontSize: 17,
                color: folio.inkPrimary,
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: FolioTactileButton(
                    label: l10n.sendToFriend,
                    leadingIcon: Icons.person_outline_rounded,
                    variant: FolioButtonVariant.primaryCoral,
                    onPressed: () {
                      Navigator.pop(ctx);
                      showModalBottomSheet<void>(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        builder: (_) => FriendSelectionSheet(
                          customQuoteText: _quote,
                          customStoryId: _storyId,
                          customStoryTitle: _storyTitle,
                          customAuthorName: _authorName,
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: FolioTactileButton(
                    label: l10n.bookClubs,
                    leadingIcon: Icons.groups_rounded,
                    variant: FolioButtonVariant.petrolSecondary,
                    onPressed: () {
                      Navigator.pop(ctx);
                      _openClubPickerAndSend();
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _openClubPickerAndSend() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;
    final l10n = AppLocalizations.of(context)!;
    final folio = context.folio;
    final channelService = ChannelService();

    List<Map<String, dynamic>> clubs = [];
    bool loading = true;
    bool sending = false;
    bool didFetch = false;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) {
          if (!didFetch) {
            didFetch = true;
            () async {
              try {
                final clubIds =
                    (await channelService.fetchMyClubIds()).take(25).toList();
                final loaded = <Map<String, dynamic>>[];
                for (var i = 0; i < clubIds.length; i += 10) {
                  final chunk = clubIds.sublist(
                    i,
                    (i + 10 > clubIds.length) ? clubIds.length : i + 10,
                  );
                  final snap = await FirebaseFirestore.instance
                      .collection('channels')
                      .where(FieldPath.documentId, whereIn: chunk)
                      .get();
                  for (final doc in snap.docs) {
                    final m = Map<String, dynamic>.from(doc.data());
                    m['id'] = doc.id;
                    loaded.add(m);
                  }
                }
                if (ctx.mounted) {
                  setModalState(() {
                    clubs = loaded;
                    loading = false;
                  });
                }
              } catch (_) {
                if (ctx.mounted) setModalState(() => loading = false);
              }
            }();
          }

          return Container(
            height: MediaQuery.of(ctx).size.height * 0.62,
            decoration: BoxDecoration(
              color: folio.surfaceCard,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(FolioMetrics.outerRadius),
              ),
              border: Border.all(color: folio.borderSubtle),
            ),
            child: Column(
              children: [
                const SizedBox(height: 10),
                Container(
                  width: 38,
                  height: 4,
                  decoration: BoxDecoration(
                    color: folio.borderSubtle,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 12, 12, 8),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          l10n.shareToChannel,
                          style: FolioTypography.display(
                            fontSize: 17,
                            color: folio.inkPrimary,
                          ),
                        ),
                      ),
                      IconButton(
                        icon: Icon(Icons.close_rounded, color: folio.inkMuted),
                        onPressed: () => Navigator.pop(ctx),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: loading
                      ? Center(
                          child: CircularProgressIndicator(
                            color: folio.signalCoral,
                          ),
                        )
                      : clubs.isEmpty
                          ? Center(
                              child: Text(
                                l10n.bookClubNoJoined,
                                style: FolioTypography.body(
                                  color: folio.inkMuted,
                                ),
                              ),
                            )
                          : ListView.separated(
                              padding: const EdgeInsets.all(16),
                              itemCount: clubs.length,
                              separatorBuilder: (_, __) =>
                                  const SizedBox(height: 8),
                              itemBuilder: (_, i) {
                                final club = clubs[i];
                                final cid = (club['id'] ?? '').toString();
                                final cname = (club['name'] ??
                                        l10n.bookClubDefaultName)
                                    .toString();
                                return FolioBentoCard(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 12,
                                  ),
                                  borderRadius: 14,
                                  onTap: sending
                                      ? null
                                      : () async {
                                          setModalState(() => sending = true);
                                          try {
                                            final cleanQuote = _quote
                                                .replaceAll('*', '')
                                                .trim();
                                            final msg =
                                                '“$cleanQuote”\n— $_storyTitle ($_authorName)';
                                            await channelService.sendMessage(
                                              channelId: cid,
                                              content: msg,
                                              type: 'text',
                                              senderName: user.displayName ??
                                                  l10n.unknown,
                                              senderImage: user.photoURL ?? '',
                                              metadata: {
                                                if ((_storyId ?? '').isNotEmpty)
                                                  'storyId': _storyId,
                                                'storyTitle': _storyTitle,
                                              },
                                            );
                                            if (ctx.mounted) {
                                              Navigator.pop(ctx);
                                            }
                                            if (mounted) {
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                SnackBar(
                                                  content:
                                                      Text(l10n.sentTo(cname)),
                                                  backgroundColor:
                                                      folio.statusSuccess,
                                                ),
                                              );
                                            }
                                          } catch (e) {
                                            if (ctx.mounted) {
                                              setModalState(
                                                () => sending = false,
                                              );
                                            }
                                            if (mounted) {
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    l10n.error(e.toString()),
                                                  ),
                                                  backgroundColor:
                                                      folio.statusDanger,
                                                ),
                                              );
                                            }
                                          }
                                        },
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.groups_rounded,
                                        color: folio.petrolTeal,
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Text(
                                          cname,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: FolioTypography.display(
                                            fontSize: 14.5,
                                            color: folio.inkPrimary,
                                          ),
                                        ),
                                      ),
                                      Icon(
                                        Icons.send_rounded,
                                        size: 18,
                                        color: folio.signalCoral,
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Future<File?> _renderCardPngFile({required bool persistToDocs}) async {
    final boundary =
        _cardKey.currentContext?.findRenderObject() as RenderRepaintBoundary?;
    if (boundary == null) return null;
    final image = await boundary.toImage(pixelRatio: 3.0);
    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    if (byteData == null) return null;
    final dir = persistToDocs
        ? await getApplicationDocumentsDirectory()
        : await getTemporaryDirectory();
    final targetDir =
        persistToDocs ? Directory('${dir.path}/codex_quotes') : dir;
    if (persistToDocs && !await targetDir.exists()) {
      await targetDir.create(recursive: true);
    }
    final ratioTag = _aspectRatio.label.replaceAll(':', 'x');
    final file = File(
      '${targetDir.path}/codex_quote_${ratioTag}_${DateTime.now().millisecondsSinceEpoch}.png',
    );
    await file.writeAsBytes(byteData.buffer.asUint8List());
    return file;
  }

  Future<void> _savePng() async {
    if (_savingPng) return;
    final l10n = AppLocalizations.of(context)!;
    final folio = context.folio;
    setState(() => _savingPng = true);
    try {
      final file = await _renderCardPngFile(persistToDocs: true);
      if (file == null || !mounted) return;
      HapticFeedback.mediumImpact();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.downloadCompleteMsg),
          backgroundColor: folio.statusSuccess,
          action: SnackBarAction(
            label: l10n.share,
            textColor: Colors.white,
            onPressed: () {
              SharePlus.instance.share(
                ShareParams(
                  files: [XFile(file.path)],
                  text: l10n.storyTitleAuthorName(_storyTitle, _authorName),
                ),
              );
            },
          ),
        ),
      );
    } catch (e) {
      debugPrint('Save PNG error: $e');
    } finally {
      if (mounted) setState(() => _savingPng = false);
    }
  }

  Future<void> _share() async {
    final l10n = AppLocalizations.of(context)!;
    try {
      final file = await _renderCardPngFile(persistToDocs: false);
      if (file == null) return;
      await SharePlus.instance.share(
        ShareParams(
          files: [XFile(file.path)],
          text: l10n.storyTitleAuthorName(_storyTitle, _authorName),
        ),
      );
    } catch (e) {
      debugPrint('Share error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final folio = context.folio;
    final t = _templates[_selectedTemplate];
    final hasCover = (_coverUrl ?? '').trim().startsWith('http');
    final useCoverBg = _useBlurredCover && hasCover;

    final effectiveTextColor = useCoverBg ? const Color(0xFFFAF7F2) : t.textColor;
    final effectiveSubColor =
        useCoverBg ? const Color(0xFFD0D4DF) : t.subtitleColor;
    final isLightSurface = !useCoverBg && t.isLightSurface;
    final isCompactCard = _aspectRatio == _QuoteAspectRatio.square1x1;

    final quoteBaseStyle = _safeGoogleFont(
      _fonts[_selectedFont],
      color: effectiveTextColor,
      fontSize: isCompactCard
          ? (_quote.length > 180 ? 12.5 : 15.0)
          : (_quote.length > 220 ? 13.5 : (_quote.length > 140 ? 15.5 : 18.0)),
      fontWeight: FontWeight.w500,
      height: 1.46,
      fontStyle: FontStyle.italic,
    );

    return Scaffold(
      backgroundColor: folio.bgCanvas,
      appBar: AppBar(
        backgroundColor: folio.bgCanvas,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leadingWidth: 58,
        leading: Center(
          child: Padding(
            padding: const EdgeInsets.only(left: 10),
            child: FolioIconButton(
              icon: Icons.arrow_back_rounded,
              onPressed: () => Navigator.of(context).maybePop(),
              size: 38,
              backgroundColor: folio.surfaceCard,
              iconColor: folio.inkPrimary,
            ),
          ),
        ),
        title: Text(
          l10n.quoteStudioTitle,
          style: FolioTypography.display(
            fontSize: 18,
            color: folio.inkPrimary,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: FolioTactileButton(
              label: l10n.quoteShare,
              leadingIcon: Icons.share_rounded,
              variant: FolioButtonVariant.primaryCoral,
              height: 40,
              onPressed: _share,
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            height: FolioMetrics.hairline,
            color: folio.borderSubtle,
          ),
        ),
      ),
      body: Column(
        children: [
          // Top Story Search & Edit Quote Quick Bar
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 4),
            child: Row(
              children: [
                Expanded(
                  child: FolioBentoCard(
                    onTap: _openStorySearchSheet,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 9,
                    ),
                    borderRadius: 12,
                    child: Row(
                      children: [
                        Icon(
                          Icons.search_rounded,
                          size: 17,
                          color: folio.signalCoral,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            _storyTitle,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: FolioTypography.body(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: folio.inkPrimary,
                            ),
                          ),
                        ),
                        Icon(
                          Icons.swap_horiz_rounded,
                          size: 16,
                          color: folio.inkMuted,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                FolioBentoCard(
                  onTap: _openQuoteEditorDialog,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 9,
                  ),
                  borderRadius: 12,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.edit_rounded,
                        size: 16,
                        color: folio.petrolTeal,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        l10n.edit,
                        style: FolioTypography.body(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          color: folio.inkPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Live Preview Canvas (9:16 | 4:5 | 1:1)
          Expanded(
            child: Center(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                child: RepaintBoundary(
                  key: _cardKey,
                  child: AspectRatio(
                    aspectRatio: _aspectRatio.ratio,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(
                        t.isPolaroid ? 10 : FolioMetrics.outerRadius,
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: !useCoverBg && t.bgColors.length > 1
                              ? LinearGradient(
                                  colors: t.bgColors,
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                )
                              : null,
                          color: !useCoverBg && t.bgColors.length == 1
                              ? t.bgColors.first
                              : const Color(0xFF0E1017),
                          borderRadius: BorderRadius.circular(
                            t.isPolaroid ? 10 : FolioMetrics.outerRadius,
                          ),
                          border: t.isPolaroid && !useCoverBg
                              ? Border.all(
                                  color: Colors.grey.shade300,
                                  width: 8,
                                )
                              : Border.all(
                                  color: t.accentBorderColor ??
                                      folio.borderSubtle,
                                  width: t.accentBorderColor != null
                                      ? 1.5
                                      : FolioMetrics.hairline,
                                ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.22),
                              blurRadius: 20,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            // Optional Blurred Book Cover Background + Nocturnal Vignette
                            if (useCoverBg) ...[
                              ImageFiltered(
                                imageFilter: ui.ImageFilter.blur(
                                  sigmaX: 16,
                                  sigmaY: 16,
                                ),
                                child: Transform.scale(
                                  scale: 1.12,
                                  child: CodexCachedImage(
                                    imageUrl: _coverUrl!,
                                    fit: BoxFit.cover,
                                    width: double.infinity,
                                    height: double.infinity,
                                  ),
                                ),
                              ),
                              DecoratedBox(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      const Color(0xFF0E1017)
                                          .withValues(alpha: 0.56),
                                      const Color(0xFF0E1017)
                                          .withValues(alpha: 0.44),
                                      const Color(0xFF0E1017)
                                          .withValues(alpha: 0.84),
                                    ],
                                    stops: const [0.0, 0.45, 1.0],
                                  ),
                                ),
                              ),
                            ],

                            // Editorial Inner Frame
                            Positioned.fill(
                              child: Padding(
                                padding: const EdgeInsets.all(12),
                                child: DecoratedBox(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(
                                      color: (t.accentBorderColor ??
                                              effectiveSubColor)
                                          .withValues(
                                        alpha: t.accentBorderColor != null
                                            ? 0.42
                                            : 0.2,
                                      ),
                                      width: 1,
                                    ),
                                  ),
                                ),
                              ),
                            ),

                            // Card Content
                            Padding(
                              padding: EdgeInsets.fromLTRB(
                                22,
                                isCompactCard ? 18 : 24,
                                22,
                                isCompactCard ? 16 : 20,
                              ),
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 9,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: effectiveSubColor
                                              .withValues(alpha: 0.14),
                                          borderRadius: BorderRadius.circular(
                                            FolioMetrics.innerRadius,
                                          ),
                                          border: Border.all(
                                            color: effectiveSubColor
                                                .withValues(alpha: 0.3),
                                            width: 0.8,
                                          ),
                                        ),
                                        child: Text(
                                          l10n.webQuoteCardUpper,
                                          style: FolioTypography.mono(
                                            color: effectiveTextColor,
                                            fontSize: 9,
                                            fontWeight: FontWeight.w700,
                                            letterSpacing: 1.1,
                                          ),
                                        ),
                                      ),
                                      Icon(
                                        Icons.format_quote_rounded,
                                        size: 24,
                                        color: effectiveTextColor
                                            .withValues(alpha: 0.65),
                                      ),
                                    ],
                                  ),
                                  const Spacer(),
                                  Flexible(
                                    flex: 6,
                                    child: Center(
                                      child: SingleChildScrollView(
                                        physics:
                                            const NeverScrollableScrollPhysics(),
                                        child: Text.rich(
                                          TextSpan(
                                            style: quoteBaseStyle,
                                            children:
                                                _buildHighlightedQuoteSpans(
                                              _quote,
                                              quoteBaseStyle,
                                              isLightSurface,
                                            ),
                                          ),
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: isCompactCard ? 8 : 14),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Container(
                                        width: 22,
                                        height: 1.5,
                                        color: effectiveSubColor
                                            .withValues(alpha: 0.45),
                                      ),
                                      const SizedBox(width: 8),
                                      Container(
                                        width: 5,
                                        height: 5,
                                        decoration: BoxDecoration(
                                          color: effectiveSubColor,
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Container(
                                        width: 22,
                                        height: 1.5,
                                        color: effectiveSubColor
                                            .withValues(alpha: 0.45),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: isCompactCard ? 8 : 12),
                                  Text(
                                    folioUpper(context, _storyTitle),
                                    textAlign: TextAlign.center,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.montserrat(
                                      color: effectiveTextColor,
                                      fontSize: isCompactCard ? 11.5 : 13,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: 1.4,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    '— $_authorName',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.outfit(
                                      color: effectiveSubColor
                                          .withValues(alpha: 0.88),
                                      fontSize: isCompactCard ? 11 : 12,
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                                  const Spacer(),
                                  if (_showWatermarkBadge)
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 5,
                                      ),
                                      decoration: BoxDecoration(
                                        color: effectiveTextColor
                                            .withValues(alpha: 0.08),
                                        borderRadius:
                                            BorderRadius.circular(999),
                                        border: Border.all(
                                          color: effectiveSubColor
                                              .withValues(alpha: 0.35),
                                          width: 0.9,
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          SizedBox(
                                            width: 18,
                                            height: 18,
                                            child: CustomPaint(
                                              painter: _MiniQrBadgePainter(
                                                color: effectiveTextColor,
                                                seed: _storyId ?? _storyTitle,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 7),
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Text(
                                                'CODEX',
                                                style: GoogleFonts.montserrat(
                                                  color: effectiveTextColor,
                                                  fontSize: 9.5,
                                                  fontWeight: FontWeight.w900,
                                                  letterSpacing: 2.2,
                                                  height: 1.1,
                                                ),
                                              ),
                                              Text(
                                                'codexstories.com',
                                                style: FolioTypography.mono(
                                                  color: effectiveSubColor
                                                      .withValues(alpha: 0.9),
                                                  fontSize: 7.5,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Bottom Studio Controls Deck
          Container(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
            decoration: BoxDecoration(
              color: folio.surfaceCard,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(FolioMetrics.outerRadius),
              ),
              border: Border(
                top: BorderSide(
                  color: folio.borderSubtle,
                  width: FolioMetrics.hairline,
                ),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Row 1: Aspect Ratio Switcher + Blurred Cover Toggle + QR Badge Toggle
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      ..._QuoteAspectRatio.values.map((ar) {
                        final selected = _aspectRatio == ar;
                        return Padding(
                          padding: const EdgeInsets.only(right: 6),
                          child: _studioChip(
                            folio: folio,
                            label: ar.label,
                            icon: ar == _QuoteAspectRatio.square1x1
                                ? Icons.crop_square_rounded
                                : Icons.crop_portrait_rounded,
                            selected: selected,
                            onTap: () {
                              HapticFeedback.selectionClick();
                              setState(() => _aspectRatio = ar);
                            },
                          ),
                        );
                      }),
                      Padding(
                        padding: const EdgeInsets.only(right: 6),
                        child: _studioChip(
                          folio: folio,
                          label: 'Blur Cover',
                          icon: Icons.blur_on_rounded,
                          selected: useCoverBg,
                          enabled: hasCover,
                          onTap: () {
                            if (!hasCover) {
                              _openStorySearchSheet();
                              return;
                            }
                            HapticFeedback.selectionClick();
                            setState(
                              () => _useBlurredCover = !_useBlurredCover,
                            );
                          },
                        ),
                      ),
                      _studioChip(
                        folio: folio,
                        label: 'QR Badge',
                        icon: Icons.qr_code_2_rounded,
                        selected: _showWatermarkBadge,
                        onTap: () {
                          HapticFeedback.selectionClick();
                          setState(
                            () => _showWatermarkBadge = !_showWatermarkBadge,
                          );
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),

                // Row 2: Templates (including unlockable Premium quote_pack themes)
                SizedBox(
                  height: 48,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: _templates.length,
                    itemBuilder: (ctx, i) {
                      final tmpl = _templates[i];
                      final unlocked = _isTemplateUnlocked(tmpl);
                      final isSelected = i == _selectedTemplate && !useCoverBg;
                      return GestureDetector(
                        onTap: () {
                          HapticFeedback.selectionClick();
                          if (!unlocked) {
                            _showUnlockThemeSheet(i);
                            return;
                          }
                          setState(() {
                            _useBlurredCover = false;
                            _selectedTemplate = i;
                          });
                        },
                        child: Container(
                          width: 44,
                          height: 44,
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          decoration: BoxDecoration(
                            gradient: tmpl.bgColors.length > 1
                                ? LinearGradient(colors: tmpl.bgColors)
                                : null,
                            color: tmpl.bgColors.length == 1
                                ? tmpl.bgColors.first
                                : null,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: isSelected
                                  ? folio.signalCoral
                                  : (tmpl.accentBorderColor ??
                                      folio.borderSubtle),
                              width: isSelected
                                  ? 2.6
                                  : (tmpl.packId != null
                                      ? 1.5
                                      : FolioMetrics.hairline),
                            ),
                          ),
                          child: !unlocked
                              ? Container(
                                  decoration: BoxDecoration(
                                    color: Colors.black.withValues(alpha: 0.45),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.lock_rounded,
                                    color: Color(0xFFE5B96B),
                                    size: 16,
                                  ),
                                )
                              : (tmpl.packId != null
                                  ? Align(
                                      alignment: Alignment.bottomRight,
                                      child: Container(
                                        width: 14,
                                        height: 14,
                                        decoration: const BoxDecoration(
                                          color: Color(0xFFF97316),
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Icon(
                                          Icons.auto_awesome_rounded,
                                          size: 9,
                                          color: Colors.white,
                                        ),
                                      ),
                                    )
                                  : null),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 8),

                // Row 3: Fonts
                SizedBox(
                  height: 36,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: _fonts.length,
                    itemBuilder: (ctx, i) {
                      final isSelected = i == _selectedFont;
                      return GestureDetector(
                        onTap: () {
                          HapticFeedback.selectionClick();
                          setState(() => _selectedFont = i);
                        },
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 13,
                            vertical: 7,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? folio.contrastBlock
                                : folio.bgCanvas,
                            borderRadius: BorderRadius.circular(
                              FolioMetrics.capsuleRadius,
                            ),
                            border: Border.all(
                              color: isSelected
                                  ? folio.contrastBlock
                                  : folio.borderSubtle,
                              width: FolioMetrics.hairline,
                            ),
                          ),
                          child: Text(
                            _fonts[i],
                            style: _safeGoogleFont(
                              _fonts[i],
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                              color: isSelected
                                  ? folio.contrastInk
                                  : folio.inkSecondary,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 10),

                // Row 4: Direct Actions (Post as Cody's | Send Club/Friend | Save PNG)
                Row(
                  children: [
                    Expanded(
                      flex: 4,
                      child: FolioTactileButton(
                        label: l10n.codysYayinla,
                        leadingIcon: Icons.local_fire_department_rounded,
                        variant: FolioButtonVariant.primaryCoral,
                        height: 40,
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        phase: _publishingCody
                            ? FolioButtonPhase.loading
                            : FolioButtonPhase.idle,
                        onPressed: _publishingCody ? null : _postAsCodys,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      flex: 3,
                      child: FolioTactileButton(
                        label: l10n.send,
                        leadingIcon: Icons.send_rounded,
                        variant: FolioButtonVariant.petrolSecondary,
                        height: 40,
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        onPressed: _openSendToClubOrFriendSheet,
                      ),
                    ),
                    const SizedBox(width: 8),
                    FolioIconButton(
                      icon: _savingPng
                          ? Icons.hourglass_top_rounded
                          : Icons.download_rounded,
                      size: 40,
                      backgroundColor: folio.bgCanvas,
                      iconColor: folio.inkPrimary,
                      borderColor: folio.borderSubtle,
                      onPressed: _savingPng ? null : _savePng,
                    ),
                  ],
                ),
                SizedBox(height: MediaQuery.of(context).padding.bottom + 2),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _studioChip({
    required FolioTokens folio,
    required String label,
    required IconData icon,
    required bool selected,
    required VoidCallback onTap,
    bool enabled = true,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: selected
              ? folio.signalCoral.withValues(alpha: 0.16)
              : folio.bgCanvas,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: selected ? folio.signalCoral : folio.borderSubtle,
            width: selected ? 1.2 : FolioMetrics.hairline,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 13.5,
              color: selected
                  ? folio.signalCoral
                  : (enabled ? folio.inkSecondary : folio.inkMuted),
            ),
            const SizedBox(width: 5),
            Text(
              label,
              style: FolioTypography.mono(
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
                color: selected
                    ? folio.signalCoral
                    : (enabled ? folio.inkPrimary : folio.inkMuted),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuoteTemplate {
  final String name;
  final List<Color> bgColors;
  final Color textColor;
  final Color subtitleColor;
  final bool isLightSurface;
  final bool isPolaroid;
  final String? packId;
  final int coinPrice;
  final Color? accentBorderColor;

  const _QuoteTemplate({
    required this.name,
    required this.bgColors,
    required this.textColor,
    required this.subtitleColor,
    this.isLightSurface = false,
    this.isPolaroid = false,
    this.packId,
    this.coinPrice = 0,
    this.accentBorderColor,
  });
}

/// Deterministic crisp mini QR-style watermark badge painter for codexstories.com
class _MiniQrBadgePainter extends CustomPainter {
  final Color color;
  final String seed;

  _MiniQrBadgePainter({required this.color, required this.seed});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    const grid = 5;
    final cell = size.width / grid;
    var hash = seed.codeUnits.fold<int>(17, (acc, c) => (acc * 31 + c) & 0x7FFF);

    void drawCell(int x, int y) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(
            x * cell + 0.4,
            y * cell + 0.4,
            cell - 0.8,
            cell - 0.8,
          ),
          const Radius.circular(0.8),
        ),
        paint,
      );
    }

    // Finder anchors + deterministic inner dots
    for (var y = 0; y < grid; y++) {
      for (var x = 0; x < grid; x++) {
        final isCorner = (x <= 1 && y <= 1) ||
            (x >= grid - 2 && y <= 1) ||
            (x <= 1 && y >= grid - 2);
        if (isCorner) {
          drawCell(x, y);
        } else {
          hash = (hash * 1103515245 + 12345) & 0x7FFF;
          if ((hash & 1) == 1) drawCell(x, y);
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant _MiniQrBadgePainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.seed != seed;
}
