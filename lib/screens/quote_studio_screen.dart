import 'dart:ui' as ui;
import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:share_plus/share_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/common/codex_cached_image.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';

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

class QuoteStudioScreen extends StatefulWidget {
  final String quote;
  final String storyTitle;
  final String authorName;
  final String? coverUrl;

  const QuoteStudioScreen({
    super.key,
    this.quote = '',
    this.storyTitle = '',
    this.authorName = '',
    this.coverUrl,
  });

  @override
  State<QuoteStudioScreen> createState() => _QuoteStudioScreenState();
}

class _QuoteStudioScreenState extends State<QuoteStudioScreen> {
  final GlobalKey _cardKey = GlobalKey();
  int _selectedTemplate = 4;
  int _selectedFont = 0;

  late String _quote;
  late String _storyTitle;
  late String _authorName;
  bool _initializedDefaults = false;

  final List<String> _fonts = [
    'Merriweather',
    'Outfit',
    'Playfair Display',
    'Lora',
    'Raleway',
    'Cormorant Garamond',
  ];

  List<_QuoteTemplate> get _templates => [
        _QuoteTemplate('Editorial', [const Color(0xFFFAF7F0)],
            const Color(0xFF181816), const Color(0xFF6B6A64)),
        _QuoteTemplate(
            'Obsidian',
            [const Color(0xFF0D0F14), const Color(0xFF1C2029)],
            const Color(0xFFF5F5F0),
            const Color(0xFFA0A4AD)),
        _QuoteTemplate(
            'Burgundy Folio',
            [const Color(0xFF2B1018), const Color(0xFF561D2C)],
            const Color(0xFFFDF7F0),
            const Color(0xFFE0B4A4)),
        _QuoteTemplate(
            'Sunset',
            [const Color(0xFFC23B1F), const Color(0xFFE6833A)],
            Colors.white,
            const Color(0xFFFFE4CE)),
        _QuoteTemplate(
            'Petrol',
            [const Color(0xFF0E3D4F), const Color(0xFF17667A)],
            const Color(0xFFF2F8FA),
            const Color(0xFF9AD0DC)),
        _QuoteTemplate(
            'Forest',
            [const Color(0xFF153226), const Color(0xFF265440)],
            const Color(0xFFF1F7F3),
            const Color(0xFFA9D3BE)),
        _QuoteTemplate(
            'Parchment',
            [const Color(0xFFF8F4EA), const Color(0xFFEAE1CD)],
            const Color(0xFF3A2416),
            const Color(0xFF70503C)),
        _QuoteTemplate(
            'Midnight Velvet',
            [const Color(0xFF161326), const Color(0xFF2B234A)],
            const Color(0xFFF4EFE6),
            const Color(0xFFD9B26F)),
        _QuoteTemplate(
            'Dusty Rose',
            [const Color(0xFF421C2D), const Color(0xFF7B3854)],
            const Color(0xFFFFF5F8),
            const Color(0xFFF2C2D4)),
        _QuoteTemplate('Polaroid', [Colors.white], const Color(0xFF1A1A1A),
            const Color(0xFF6D6D6D)),
      ];

  @override
  void initState() {
    super.initState();
    _quote = widget.quote;
    _storyTitle = widget.storyTitle;
    _authorName = widget.authorName;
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

  Future<void> _openStorySearchSheet() async {
    final l10n = AppLocalizations.of(context)!;
    final folio = context.folio;
    final uid = FirebaseAuth.instance.currentUser?.uid ?? '';

    List<Map<String, dynamic>> allStories = [];
    List<Map<String, dynamic>> myStories = [];
    bool loading = true;
    String activeTab = 'all'; // 'all' | 'mine'
    String searchText = '';
    bool didFetch = false;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setModalState) {
            if (!didFetch) {
              didFetch = true;
              Future.wait([
                FirebaseFirestore.instance
                    .collection('stories')
                    .where('isPublished', isEqualTo: true)
                    .orderBy('stats.views', descending: true)
                    .limit(80)
                    .get()
                    .catchError((_) => FirebaseFirestore.instance
                        .collection('stories')
                        .where('isPublished', isEqualTo: true)
                        .limit(1)
                        .get()),
                if (uid.isNotEmpty)
                  FirebaseFirestore.instance
                      .collection('stories')
                      .where('authorId', isEqualTo: uid)
                      .limit(40)
                      .get()
                      .catchError((_) => FirebaseFirestore.instance
                          .collection('stories')
                          .where('authorId', isEqualTo: uid)
                          .limit(1)
                          .get()),
              ]).then((snaps) {
                final pub = snaps[0].docs.map((d) {
                  final m = Map<String, dynamic>.from(d.data());
                  m['id'] = d.id;
                  return m;
                }).where((m) => m['isMature'] != true).toList();
                final mine = snaps.length > 1
                    ? snaps[1].docs.map((d) {
                        final m = Map<String, dynamic>.from(d.data());
                        m['id'] = d.id;
                        return m;
                      }).toList()
                    : <Map<String, dynamic>>[];
                if (ctx.mounted) {
                  setModalState(() {
                    allStories = pub;
                    myStories = mine;
                    loading = false;
                  });
                }
              });
            }

            final source = activeTab == 'mine' ? myStories : allStories;
            final qFold = _foldSearch(searchText);
            final filtered = qFold.isEmpty
                ? source
                : source.where((m) {
                    final tStr = _foldSearch((m['title'] ?? '').toString());
                    final aStr = _foldSearch((m['authorName'] ?? '').toString());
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
                          icon: Icon(Icons.close_rounded, color: folio.inkMuted),
                          onPressed: () => Navigator.pop(ctx),
                        ),
                      ],
                    ),
                  ),
                  if (myStories.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      child: Row(
                        children: [
                          Expanded(
                            child: _sheetTabPill(
                              folio: folio,
                              label: l10n.quoteStudioAllStoriesTab,
                              selected: activeTab == 'all',
                              onTap: () => setModalState(() => activeTab = 'all'),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: _sheetTabPill(
                              folio: folio,
                              label:
                                  '${l10n.quoteStudioMyStoriesTab} (${myStories.length})',
                              selected: activeTab == 'mine',
                              onTap: () => setModalState(() => activeTab = 'mine'),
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
                    child: loading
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
                                  final title =
                                      (item['title'] ?? '').toString();
                                  final author =
                                      (item['authorName'] ?? '').toString();
                                  final cover =
                                      (item['coverUrl'] ?? '').toString();
                                  return FolioBentoCard(
                                    padding: const EdgeInsets.all(10),
                                    borderRadius: 14,
                                    onTap: () {
                                      setState(() {
                                        _storyTitle = title;
                                        if (author.isNotEmpty) {
                                          _authorName = author;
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
                                                    color: folio.surfaceElevated,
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
                Text(
                  l10n.quoteStudioTitle,
                  style: FolioTypography.display(
                    fontSize: 17,
                    color: folio.inkPrimary,
                  ),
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

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final folio = context.folio;
    final t = _templates[_selectedTemplate];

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
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: Row(
              children: [
                Expanded(
                  child: FolioBentoCard(
                    onTap: _openStorySearchSheet,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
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
                    vertical: 10,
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
          Expanded(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: RepaintBoundary(
                  key: _cardKey,
                  child: AspectRatio(
                    aspectRatio: 9 / 16,
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: t.bgColors.length > 1
                            ? LinearGradient(
                                colors: t.bgColors,
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              )
                            : null,
                        color: t.bgColors.length == 1 ? t.bgColors.first : null,
                        borderRadius: BorderRadius.circular(
                          _selectedTemplate == 9 ? 10 : FolioMetrics.outerRadius,
                        ),
                        border: _selectedTemplate == 9
                            ? Border.all(color: Colors.grey.shade300, width: 8)
                            : Border.all(
                                color: folio.borderSubtle,
                                width: FolioMetrics.hairline,
                              ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.18),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Stack(
                        children: [
                          Positioned.fill(
                            child: Padding(
                              padding: const EdgeInsets.all(14),
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(
                                    color:
                                        t.subtitleColor.withValues(alpha: 0.2),
                                    width: 1,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(26, 26, 26, 22),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: t.subtitleColor
                                            .withValues(alpha: 0.14),
                                        borderRadius: BorderRadius.circular(
                                            FolioMetrics.innerRadius),
                                        border: Border.all(
                                          color: t.subtitleColor
                                              .withValues(alpha: 0.3),
                                          width: 0.8,
                                        ),
                                      ),
                                      child: Text(
                                        l10n.webQuoteCardUpper,
                                        style: FolioTypography.mono(
                                          color: t.textColor,
                                          fontSize: 9.5,
                                          fontWeight: FontWeight.w700,
                                          letterSpacing: 1.1,
                                        ),
                                      ),
                                    ),
                                    Icon(
                                      Icons.format_quote_rounded,
                                      size: 26,
                                      color:
                                          t.textColor.withValues(alpha: 0.65),
                                    ),
                                  ],
                                ),
                                const Spacer(),
                                Text(
                                  _quote.length > 300
                                      ? '“${_quote.substring(0, 300)}...”'
                                      : '“$_quote”',
                                  textAlign: TextAlign.center,
                                  style: _safeGoogleFont(
                                    _fonts[_selectedFont],
                                    color: t.textColor,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w500,
                                    height: 1.58,
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                                const SizedBox(height: 22),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      width: 24,
                                      height: 1.5,
                                      color: t.subtitleColor
                                          .withValues(alpha: 0.45),
                                    ),
                                    const SizedBox(width: 8),
                                    Container(
                                      width: 5,
                                      height: 5,
                                      decoration: BoxDecoration(
                                        color: t.subtitleColor,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Container(
                                      width: 24,
                                      height: 1.5,
                                      color: t.subtitleColor
                                          .withValues(alpha: 0.45),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 14),
                                Text(
                                  _storyTitle.toUpperCase(),
                                  textAlign: TextAlign.center,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.montserrat(
                                    color: t.textColor,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 1.5,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '— $_authorName',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.outfit(
                                    color:
                                        t.subtitleColor.withValues(alpha: 0.85),
                                    fontSize: 12,
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                                const Spacer(),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: t.textColor.withValues(alpha: 0.08),
                                    borderRadius: BorderRadius.circular(999),
                                    border: Border.all(
                                      color: t.subtitleColor
                                          .withValues(alpha: 0.35),
                                      width: 0.9,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Image.asset(
                                        'assets/images/logo.png',
                                        width: 18,
                                        height: 18,
                                        fit: BoxFit.contain,
                                        errorBuilder: (_, __, ___) => Icon(
                                          Icons.auto_stories_rounded,
                                          size: 16,
                                          color: t.textColor,
                                        ),
                                      ),
                                      const SizedBox(width: 6),
                                      Text(
                                        'CODEX',
                                        style: GoogleFonts.montserrat(
                                          color: t.textColor,
                                          fontSize: 10.5,
                                          fontWeight: FontWeight.w900,
                                          letterSpacing: 2.8,
                                        ),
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
          Container(
            padding: const EdgeInsets.all(16),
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
                SizedBox(
                  height: 52,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: _templates.length,
                    itemBuilder: (ctx, i) {
                      final tmpl = _templates[i];
                      final isSelected = i == _selectedTemplate;
                      return GestureDetector(
                        onTap: () {
                          HapticFeedback.selectionClick();
                          setState(() => _selectedTemplate = i);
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
                                  : folio.borderSubtle,
                              width: isSelected ? 2.5 : FolioMetrics.hairline,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  height: 38,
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
                            horizontal: 14,
                            vertical: 8,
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
                              fontSize: 13,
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
                SizedBox(height: MediaQuery.of(context).padding.bottom + 4),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _share() async {
    final l10n = AppLocalizations.of(context)!;
    try {
      final boundary =
          _cardKey.currentContext?.findRenderObject() as RenderRepaintBoundary?;
      if (boundary == null) return;
      final image = await boundary.toImage(pixelRatio: 3.0);
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      if (byteData == null) return;
      final dir = await getTemporaryDirectory();
      final file = File(
        '${dir.path}/codex_quote_${DateTime.now().millisecondsSinceEpoch}.png',
      );
      await file.writeAsBytes(byteData.buffer.asUint8List());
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
}

class _QuoteTemplate {
  final String name;
  final List<Color> bgColors;
  final Color textColor;
  final Color subtitleColor;
  _QuoteTemplate(this.name, this.bgColors, this.textColor, this.subtitleColor);
}
