import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../data/literary_daily_quotes.dart';
import '../../../providers/locale_provider.dart';
import '../../../theme/mobile_folio_theme.dart';
import '../../mobile/folio_bento.dart';
import '../../mobile/folio_buttons.dart';
import '../../skeleton/skeleton_loaders.dart';

enum _QuotePublishMode { pool, todayOnly, permanent }

class _PreviewQuote {
  final String quote;
  final String author;
  final String storyTitle;
  final String? storyId;
  final bool isLive;
  final bool isTodayOverride;
  final bool isPermanentPin;
  final int activeIndex;
  final int poolLength;
  final String? activeDocId;

  const _PreviewQuote({
    required this.quote,
    required this.author,
    required this.storyTitle,
    required this.storyId,
    required this.isLive,
    required this.isTodayOverride,
    required this.isPermanentPin,
    required this.activeIndex,
    required this.poolLength,
    this.activeDocId,
  });
}

class AdminDailyQuoteTab extends StatefulWidget {
  const AdminDailyQuoteTab({super.key});

  @override
  State<AdminDailyQuoteTab> createState() => _AdminDailyQuoteTabState();
}

class _AdminDailyQuoteTabState extends State<AdminDailyQuoteTab> {
  static const int _pageSize = 30;

  AppLocalizations get l10n => AppLocalizations.of(context)!;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  String _selectedLangCode = 'tr';

  Map<String, dynamic>? _configData;
  final List<QueryDocumentSnapshot<Map<String, dynamic>>> _poolDocs = [];
  List<QueryDocumentSnapshot<Map<String, dynamic>>> _previewLangDocs = const [];
  DocumentSnapshot<Map<String, dynamic>>? _lastQuoteDoc;
  bool _loading = true;
  bool _loadingMore = false;
  bool _hasMore = true;
  String? _loadError;

  static List<String> get _filterCodes => ['all', ...kSupportedLanguageCodes];

  @override
  void initState() {
    super.initState();
    _loadAll(reset: true);
  }

  Future<void> _loadAll({bool reset = true}) async {
    if (reset && mounted) {
      setState(() {
        _loading = true;
        _loadError = null;
        _poolDocs.clear();
        _lastQuoteDoc = null;
        _hasMore = true;
      });
    }
    try {
      final targetLang = _selectedLangCode == 'all' ? 'tr' : _selectedLangCode;
      final configFuture =
          _firestore.collection('app_config').doc('daily_quote').get();
      final previewFuture = _selectedLangCode == 'all'
          ? _firestore
              .collection('daily_quotes')
              .where('language', isEqualTo: targetLang)
              .limit(_pageSize)
              .get()
          : null;

      final configSnap = await configFuture;
      final previewSnap = previewFuture != null ? await previewFuture : null;

      if (mounted) {
        setState(() {
          _configData = configSnap.data();
          if (previewSnap != null) {
            _previewLangDocs = previewSnap.docs;
          }
        });
      }
      await _loadQuotesPage(reset: true);
    } catch (e) {
      if (mounted) {
        setState(() {
          _loadError = e.toString();
          _loading = false;
        });
      }
    }
  }

  Future<void> _loadQuotesPage({bool reset = false}) async {
    if (!reset && (_loadingMore || !_hasMore)) return;
    if (!reset && mounted) setState(() => _loadingMore = true);
    try {
      Query<Map<String, dynamic>> q = _firestore.collection('daily_quotes');
      if (_selectedLangCode != 'all') {
        q = q.where('language', isEqualTo: _selectedLangCode);
      }
      if (!reset && _lastQuoteDoc != null) {
        q = q.startAfterDocument(_lastQuoteDoc!);
      }
      final snap = await q.limit(_pageSize).get();
      if (!mounted) return;
      setState(() {
        if (reset) _poolDocs.clear();
        _poolDocs.addAll(snap.docs);
        if (_selectedLangCode != 'all') {
          _previewLangDocs = List.of(_poolDocs);
        }
        _lastQuoteDoc = snap.docs.isNotEmpty ? snap.docs.last : _lastQuoteDoc;
        _hasMore = snap.docs.length == _pageSize;
        _loading = false;
        _loadingMore = false;
        _loadError = null;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loadError = e.toString();
        _loading = false;
        _loadingMore = false;
      });
    }
  }

  String _getLanguageRaw(String code) {
    if (code == 'all') return l10n.adminQuoteAllLangsEmoji;
    return kLanguageNames[code] ?? folioUpper(context, code);
  }

  String _getLanguageFlag(String code) {
    final raw = _getLanguageRaw(code);
    final parts = raw.split(' ');
    return parts.isNotEmpty ? parts.first : '🌐';
  }

  String _getLanguageName(String code) {
    if (code == 'all') return l10n.adminQuoteAllLangs;
    final raw = kLanguageNames[code];
    if (raw == null) return folioUpper(context, code);
    final spaceIdx = raw.indexOf(' ');
    return spaceIdx != -1 ? raw.substring(spaceIdx + 1) : raw;
  }

  // --- PUBLISH QUOTE TO HOMEPAGE FOR A SPECIFIC LANGUAGE ---
  Future<void> _publishQuoteData({
    required String docId,
    required String quoteLang,
    required String quote,
    required String author,
    required String storyTitle,
    String? storyId,
    String? coverUrl,
    required _QuotePublishMode mode,
  }) async {
    final String todayKey = LiteraryDailyQuotes.todayDateKey();
    final bool isPerm = mode == _QuotePublishMode.permanent;
    final String? overrideDate =
        mode == _QuotePublishMode.todayOnly ? todayKey : null;

    final langPayload = {
      'quoteId': docId,
      'quote': quote,
      'author': author,
      'storyTitle': storyTitle,
      'storyId': storyId,
      'coverUrl': coverUrl,
      'language': quoteLang,
      'isActive': true,
      'isPermanentPin': isPerm,
      'overrideDate': overrideDate,
      'updatedAt': FieldValue.serverTimestamp(),
    };

    final Map<String, dynamic> updateData = {
      'languages': {
        quoteLang: langPayload,
      },
      'updatedAt': FieldValue.serverTimestamp(),
    };

    if (quoteLang == 'tr') {
      updateData.addAll({
        'quoteId': docId,
        'quote': quote,
        'author': author,
        'storyTitle': storyTitle,
        'storyId': storyId,
        'coverUrl': coverUrl,
        'isActive': true,
        'isPermanentPin': isPerm,
        'overrideDate': overrideDate,
      });
    }

    await _firestore.collection('app_config').doc('daily_quote').set(
          updateData,
          SetOptions(merge: true),
        );
  }

  Future<void> _publishFromDoc(
    DocumentSnapshot doc, {
    _QuotePublishMode mode = _QuotePublishMode.todayOnly,
  }) async {
    try {
      final data = doc.data() as Map<String, dynamic>;
      final quoteId = doc.id;
      final quoteLang = (data['language'] as String?)?.toLowerCase() ?? 'tr';

      await _publishQuoteData(
        docId: quoteId,
        quoteLang: quoteLang,
        quote: (data['quote'] ?? '').toString(),
        author: (data['author'] ?? '').toString(),
        storyTitle: (data['storyTitle'] ?? 'Codex').toString(),
        storyId: data['storyId'] as String?,
        coverUrl: data['coverUrl'] as String?,
        mode: mode,
      );

      await _firestore.collection('daily_quotes').doc(quoteId).update({
        'isActive': true,
        'publishedAt': FieldValue.serverTimestamp(),
      });
      await _loadAll(reset: true);

      if (mounted) {
        final t = context.folio;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              mode == _QuotePublishMode.permanent
                  ? l10n.adminQuotePinnedAlways(_getLanguageFlag(quoteLang), _getLanguageName(quoteLang))
                  : l10n.adminQuotePublishedToday(_getLanguageFlag(quoteLang), _getLanguageName(quoteLang)),
            ),
            backgroundColor: t.signalCoral,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        final t = context.folio;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.adminPublishError(e.toString())),
            backgroundColor: t.statusDanger,
          ),
        );
      }
    }
  }

  Future<void> _enableAutoRotationForLang(String langCode) async {
    try {
      await _firestore.collection('app_config').doc('daily_quote').set({
        'languages': {
          langCode: {
            'isActive': true,
            'isPermanentPin': false,
            'overrideDate': FieldValue.delete(),
            'updatedAt': FieldValue.serverTimestamp(),
          },
        },
        if (langCode == 'tr') ...{
          'isActive': true,
          'isPermanentPin': false,
          'overrideDate': FieldValue.delete(),
        },
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
      await _loadAll(reset: true);

      if (mounted) {
        final t = context.folio;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              l10n.adminQuoteAutoRotationOn(_getLanguageName(langCode)),
            ),
            backgroundColor: t.statusSuccess,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        final t = context.folio;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.hataE1(e)), backgroundColor: t.statusDanger),
        );
      }
    }
  }

  // --- TOGGLE PUBLISHED STATUS FOR A LANGUAGE ---
  Future<void> _togglePublishStatusForLang(
      String langCode, bool currentStatus) async {
    try {
      final newStatus = !currentStatus;
      await _firestore.collection('app_config').doc('daily_quote').set({
        'languages': {
          langCode: {
            'isActive': newStatus,
            'updatedAt': FieldValue.serverTimestamp(),
          },
        },
        if (langCode == 'tr') 'isActive': newStatus,
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
      await _loadAll(reset: true);

      if (mounted) {
        final t = context.folio;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(newStatus
                ? l10n.adminQuoteEnabledForLang(_getLanguageName(langCode))
                : l10n.adminQuoteHiddenForLang(_getLanguageName(langCode))),
            backgroundColor: newStatus ? t.statusSuccess : t.inkSecondary,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        final t = context.folio;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.hataE1(e)), backgroundColor: t.statusDanger),
        );
      }
    }
  }

  // --- DELETE QUOTE ---
  Future<void> _deleteQuote(String quoteId) async {
    final t = context.folio;
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: t.surfaceCard,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
          side: BorderSide(color: t.borderSubtle),
        ),
        title: Text(
          l10n.adminQuoteDeleteTitle,
          style: FolioTypography.display(
            fontWeight: FontWeight.w800,
            fontSize: 18,
            color: t.inkPrimary,
          ),
        ),
        content: Text(
          l10n.adminQuoteDeleteConfirm,
          style: FolioTypography.body(color: t.inkSecondary),
        ),
        actions: [
          FolioTactileButton(
            label: l10n.cancel,
            variant: FolioButtonVariant.outlineHairline,
            height: 40,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            onPressed: () => Navigator.pop(ctx, false),
          ),
          FolioTactileButton(
            label: l10n.deleteAction,
            variant: FolioButtonVariant.primaryCoral,
            height: 40,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            onPressed: () => Navigator.pop(ctx, true),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    try {
      await _firestore.collection('daily_quotes').doc(quoteId).delete();
      await _loadAll(reset: true);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.adminQuoteDeletedMsg),
            backgroundColor: t.signalCoral,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.adminQuoteDeleteFailed(e.toString())),
            backgroundColor: t.statusDanger,
          ),
        );
      }
    }
  }

  // --- OPEN 60-LANGUAGE SEARCH PICKER ---
  Future<void> _openLanguagePickerModal() async {
    final chosen = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        final t = ctx.folio;
        String query = '';
        return StatefulBuilder(
          builder: (context, setModalState) {
            final filtered = _filterCodes.where((code) {
              if (query.isEmpty) return true;
              final name = _getLanguageName(code).toLowerCase();
              return name.contains(query) || code.toLowerCase().contains(query);
            }).toList();

            return Container(
              height: MediaQuery.of(context).size.height * 0.78,
              decoration: BoxDecoration(
                color: t.surfaceCard,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(FolioMetrics.outerRadius),
                ),
                border: Border(
                  top: BorderSide(color: t.borderSubtle),
                  left: BorderSide(color: t.borderSubtle),
                  right: BorderSide(color: t.borderSubtle),
                ),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 12),
                  Container(
                    width: 38,
                    height: 4,
                    decoration: BoxDecoration(
                      color: t.borderSubtle,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 10),
                    child: Row(
                      children: [
                        FolioMonoBadge(
                          label: l10n.adminQuote60LangsBadge,
                          backgroundColor:
                              t.petrolTeal.withValues(alpha: 0.14),
                          textColor: t.petrolTeal,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            l10n.adminQuoteTargetLangTitle,
                            style: FolioTypography.display(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              color: t.inkPrimary,
                            ),
                          ),
                        ),
                        FolioIconButton(
                          icon: Icons.close_rounded,
                          size: 36,
                          onPressed: () => Navigator.pop(ctx),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: TextField(
                      onChanged: (v) =>
                          setModalState(() => query = v.trim().toLowerCase()),
                      style:
                          FolioTypography.body(color: t.inkPrimary, fontSize: 14),
                      decoration: InputDecoration(
                        hintText: l10n.adminQuoteSearchLangHint,
                        hintStyle: FolioTypography.body(color: t.inkMuted),
                        prefixIcon:
                            Icon(Icons.search_rounded, color: t.inkSecondary),
                        filled: true,
                        fillColor: t.surfaceElevated,
                        enabledBorder: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(FolioMetrics.midRadius),
                          borderSide: BorderSide(color: t.borderSubtle),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(FolioMetrics.midRadius),
                          borderSide: BorderSide(color: t.signalCoral),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Expanded(
                    child: ListView.separated(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                      itemCount: filtered.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 6),
                      itemBuilder: (context, index) {
                        final code = filtered[index];
                        final isSel = _selectedLangCode == code;
                        return FolioBentoCard(
                          onTap: () => Navigator.pop(ctx, code),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 11),
                          borderRadius: FolioMetrics.midRadius,
                          backgroundColor: isSel
                              ? t.signalCoral.withValues(alpha: 0.12)
                              : t.surfaceElevated,
                          borderColor: isSel ? t.signalCoral : t.borderSubtle,
                          child: Row(
                            children: [
                              Text(_getLanguageFlag(code),
                                  style: const TextStyle(fontSize: 18)),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  _getLanguageName(code),
                                  style: FolioTypography.body(
                                    fontWeight: FontWeight.w700,
                                    color:
                                        isSel ? t.signalCoral : t.inkPrimary,
                                  ),
                                ),
                              ),
                              FolioMonoBadge(
                                label: folioUpper(context, code),
                                backgroundColor: t.surfaceCard,
                                textColor: t.inkSecondary,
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

    if (chosen != null && mounted) {
      setState(() => _selectedLangCode = chosen);
      await _loadAll(reset: true);
    }
  }

  // --- STORY PICKER MODAL (PAGINATED + SERVER SEARCH, ZERO LIVE STREAM) ---
  Future<Map<String, dynamic>?> _openStoryPicker() async {
    return showModalBottomSheet<Map<String, dynamic>>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        String query = '';
        final List<Map<String, dynamic>> stories = [];
        DocumentSnapshot<Map<String, dynamic>>? lastStoryDoc;
        bool loading = true;
        bool loadingMore = false;
        bool hasMore = true;
        bool initialized = false;

        return StatefulBuilder(
          builder: (context, setPickerState) {
            final t = context.folio;

            Future<void> loadStories({bool reset = false}) async {
              if (!reset && (loadingMore || !hasMore)) return;
              setPickerState(() {
                if (reset) {
                  loading = true;
                  stories.clear();
                  lastStoryDoc = null;
                  hasMore = true;
                } else {
                  loadingMore = true;
                }
              });
              try {
                if (query.trim().isNotEmpty) {
                  final res =
                      await FirebaseFunctions.instanceFor(region: 'us-central1')
                          .httpsCallable('adminSearchDirectory')
                          .call({
                    'target': 'stories',
                    'query': query.trim(),
                    'limit': _pageSize,
                  });
                  final raw = (res.data as Map?)?['items'] as List? ?? const [];
                  if (!ctx.mounted) return;
                  setPickerState(() {
                    stories
                      ..clear()
                      ..addAll(raw
                          .whereType<Map>()
                          .map((e) => Map<String, dynamic>.from(e)));
                    hasMore = false;
                    loading = false;
                    loadingMore = false;
                  });
                } else {
                  Query<Map<String, dynamic>> q = _firestore
                      .collection('stories')
                      .where('isPublished', isEqualTo: true);
                  if (!reset && lastStoryDoc != null) {
                    q = q.startAfterDocument(lastStoryDoc!);
                  }
                  final snap = await q.limit(_pageSize).get();
                  if (!ctx.mounted) return;
                  setPickerState(() {
                    if (reset) stories.clear();
                    stories.addAll(
                      snap.docs.map((d) => <String, dynamic>{'id': d.id, ...d.data()}),
                    );
                    lastStoryDoc =
                        snap.docs.isNotEmpty ? snap.docs.last : lastStoryDoc;
                    hasMore = snap.docs.length == _pageSize;
                    loading = false;
                    loadingMore = false;
                  });
                }
              } catch (_) {
                if (!ctx.mounted) return;
                setPickerState(() {
                  loading = false;
                  loadingMore = false;
                });
              }
            }

            if (!initialized) {
              initialized = true;
              Future.microtask(() => loadStories(reset: true));
            }

            return Container(
              height: MediaQuery.of(context).size.height * 0.75,
              decoration: BoxDecoration(
                color: t.surfaceCard,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(FolioMetrics.outerRadius),
                ),
                border: Border(
                  top: BorderSide(color: t.borderSubtle),
                  left: BorderSide(color: t.borderSubtle),
                  right: BorderSide(color: t.borderSubtle),
                ),
              ),
              child: Column(
                children: [
                  Center(
                    child: Container(
                      margin: const EdgeInsets.only(top: 12, bottom: 8),
                      width: 38,
                      height: 4,
                      decoration: BoxDecoration(
                        color: t.borderSubtle,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: Row(
                      children: [
                        Icon(Icons.menu_book_rounded, color: t.signalCoral),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            l10n.adminQuotePickBookTitle,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: FolioTypography.display(
                              fontSize: 17,
                              fontWeight: FontWeight.w800,
                              color: t.inkPrimary,
                            ),
                          ),
                        ),
                        FolioIconButton(
                          icon: Icons.close_rounded,
                          size: 36,
                          onPressed: () => Navigator.pop(ctx),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            style: FolioTypography.body(
                                color: t.inkPrimary, fontSize: 14),
                            decoration: InputDecoration(
                              hintText: l10n.adminQuoteSearchBookHint,
                              hintStyle:
                                  FolioTypography.body(color: t.inkMuted),
                              prefixIcon: Icon(Icons.search_rounded,
                                  color: t.inkSecondary),
                              filled: true,
                              fillColor: t.surfaceElevated,
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                    FolioMetrics.midRadius),
                                borderSide: BorderSide(color: t.borderSubtle),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                    FolioMetrics.midRadius),
                                borderSide: BorderSide(color: t.signalCoral),
                              ),
                            ),
                            onChanged: (val) => query = val.trim(),
                            onSubmitted: (_) => loadStories(reset: true),
                          ),
                        ),
                        const SizedBox(width: 8),
                        FolioIconButton(
                          icon: Icons.search_rounded,
                          size: 42,
                          onPressed: () => loadStories(reset: true),
                        ),
                      ],
                    ),
                  ),
                  Divider(height: 16, color: t.borderSubtle),
                  Expanded(
                    child: loading
                        ? const SearchResultSkeleton(count: 4)
                        : stories.isEmpty
                            ? Center(
                                child: Text(
                                  l10n.adminQuoteNoMatchingBooks,
                                  style: FolioTypography.body(
                                      color: t.inkSecondary),
                                ),
                              )
                            : ListView.separated(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 8),
                                itemCount: stories.length + (hasMore ? 1 : 0),
                                separatorBuilder: (_, __) =>
                                    const SizedBox(height: 8),
                                itemBuilder: (context, i) {
                                  if (i >= stories.length) {
                                    return Center(
                                      child: OutlinedButton(
                                        onPressed: loadingMore
                                            ? null
                                            : () => loadStories(),
                                        child: Text(l10n.loadMore),
                                      ),
                                    );
                                  }
                                  final data = stories[i];
                                  final storyId = (data['id'] ?? '').toString();
                                  final title = (data['title'] ??
                                          l10n.editorPicksUntitled)
                                      .toString();
                                  final author = (data['authorName'] ??
                                          l10n.bilinmeyenYazar)
                                      .toString();
                                  final coverUrl = data['coverUrl'] as String?;

                                  return FolioBentoCard(
                                    onTap: () {
                                      Navigator.pop(ctx, {
                                        'storyId': storyId,
                                        'title': title,
                                        'author': author,
                                        'coverUrl': coverUrl,
                                      });
                                    },
                                    padding: const EdgeInsets.all(10),
                                    borderRadius: FolioMetrics.midRadius,
                                    backgroundColor: t.surfaceElevated,
                                    child: Row(
                                      children: [
                                        ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                              FolioMetrics.innerRadius),
                                          child: coverUrl != null &&
                                                  coverUrl.isNotEmpty
                                              ? CachedNetworkImage(
                                                  imageUrl: coverUrl,
                                                  width: 44,
                                                  height: 56,
                                                  fit: BoxFit.cover,
                                                  placeholder: (_, __) =>
                                                      Container(
                                                    width: 44,
                                                    height: 56,
                                                    color: t.surfaceCard,
                                                  ),
                                                  errorWidget: (_, __, ___) =>
                                                      Container(
                                                    width: 44,
                                                    height: 56,
                                                    color: t.surfaceCard,
                                                    child: Icon(Icons.book,
                                                        color: t.inkMuted,
                                                        size: 20),
                                                  ),
                                                )
                                              : Container(
                                                  width: 44,
                                                  height: 56,
                                                  color: t.signalCoral
                                                      .withValues(alpha: 0.14),
                                                  child: Icon(Icons.book,
                                                      color: t.signalCoral),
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
                                                style: FolioTypography.body(
                                                  fontWeight: FontWeight.w700,
                                                  fontSize: 14,
                                                  color: t.inkPrimary,
                                                ),
                                              ),
                                              const SizedBox(height: 2),
                                              Text(
                                                author,
                                                style: FolioTypography.body(
                                                  fontSize: 12,
                                                  color: t.inkSecondary,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Icon(Icons.arrow_forward_ios_rounded,
                                            size: 14, color: t.signalCoral),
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

  // --- CREATE / EDIT QUOTE DIALOG ---
  void _showQuoteDialog({
    DocumentSnapshot? existingDoc,
    _QuotePublishMode initialMode = _QuotePublishMode.pool,
  }) {
    final existingData = existingDoc?.data() as Map<String, dynamic>?;

    final quoteController = TextEditingController(
      text: existingData?['quote'] ?? '',
    );
    final authorController = TextEditingController(
      text: existingData?['author'] ?? '',
    );
    final storyTitleController = TextEditingController(
      text: existingData?['storyTitle'] ?? '',
    );

    String selectedLang = existingData?['language'] ??
        (_selectedLangCode == 'all' ? 'tr' : _selectedLangCode);
    if (!kSupportedLanguageCodes.contains(selectedLang)) {
      selectedLang = 'tr';
    }
    String? selectedStoryId = existingData?['storyId'] as String?;
    String? selectedCoverUrl = existingData?['coverUrl'] as String?;
    _QuotePublishMode publishMode = initialMode;
    bool isSaving = false;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setDialogState) {
          final t = context.folio;

          return Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
              side: BorderSide(color: t.borderSubtle),
            ),
            backgroundColor: t.surfaceCard,
            child: Container(
              constraints: const BoxConstraints(maxWidth: 540),
              padding: const EdgeInsets.all(20),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: t.contrastBlock,
                            borderRadius:
                                BorderRadius.circular(FolioMetrics.midRadius),
                          ),
                          child: Icon(Icons.format_quote_rounded,
                              color: t.signalCoral, size: 20),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              FolioMonoBadge(
                                label: existingDoc == null ? l10n.newBadge : l10n.adminEditUpper,
                                backgroundColor:
                                    t.signalCoral.withValues(alpha: 0.14),
                                textColor: t.signalCoral,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                existingDoc == null
                                    ? l10n.adminQuoteNewTitle
                                    : l10n.adminQuoteEditTitle,
                                style: FolioTypography.display(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w800,
                                  color: t.inkPrimary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // All 60 languages selector dropdown
                    Text(
                      l10n.adminQuoteLangRequiredLabel,
                      style: FolioTypography.mono(
                        fontWeight: FontWeight.w700,
                        fontSize: 10.5,
                        color: t.inkSecondary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        borderRadius:
                            BorderRadius.circular(FolioMetrics.midRadius),
                        border: Border.all(color: t.borderSubtle),
                        color: t.surfaceElevated,
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: selectedLang,
                          isExpanded: true,
                          dropdownColor: t.surfaceCard,
                          items: kSupportedLanguageCodes
                              .map((code) => DropdownMenuItem<String>(
                                    value: code,
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(_getLanguageFlag(code),
                                            style:
                                                const TextStyle(fontSize: 16)),
                                        const SizedBox(width: 10),
                                        Text(
                                          '${_getLanguageName(code)} (${folioUpper(context, code)})',
                                          style: FolioTypography.body(
                                            fontWeight: FontWeight.w600,
                                            color: t.inkPrimary,
                                            fontSize: 13.5,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ],
                                    ),
                                  ))
                              .toList(),
                          onChanged: (val) {
                            if (val != null) {
                              setDialogState(() => selectedLang = val);
                            }
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),

                    FolioBentoCard(
                      onTap: () async {
                        final picked = await _openStoryPicker();
                        if (picked != null) {
                          setDialogState(() {
                            selectedStoryId = picked['storyId'];
                            selectedCoverUrl = picked['coverUrl'];
                            storyTitleController.text = picked['title'] ?? '';
                            authorController.text = picked['author'] ?? '';
                          });
                        }
                      },
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 11),
                      borderRadius: FolioMetrics.midRadius,
                      backgroundColor: t.signalCoral.withValues(alpha: 0.08),
                      borderColor: t.signalCoral.withValues(alpha: 0.35),
                      child: Row(
                        children: [
                          Icon(Icons.auto_stories_rounded,
                              color: t.signalCoral, size: 19),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              selectedStoryId != null
                                  ? l10n.adminQuoteLinkedBookLabel(storyTitleController.text)
                                  : l10n.adminQuotePickBookAuto,
                              style: FolioTypography.body(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w700,
                                color: t.signalCoral,
                              ),
                            ),
                          ),
                          Icon(Icons.chevron_right_rounded,
                              color: t.signalCoral),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),

                    Text(
                      l10n.adminQuoteTextRequiredLabel,
                      style: FolioTypography.mono(
                        fontWeight: FontWeight.w700,
                        fontSize: 10.5,
                        color: t.inkSecondary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    TextField(
                      controller: quoteController,
                      maxLines: 4,
                      style: GoogleFonts.merriweather(
                        fontSize: 15,
                        fontStyle: FontStyle.italic,
                        color: t.inkPrimary,
                      ),
                      decoration: InputDecoration(
                        hintText: l10n.adminQuoteSamplePlaceholder,
                        hintStyle: GoogleFonts.merriweather(
                            fontSize: 14, color: t.inkMuted),
                        filled: true,
                        fillColor: t.surfaceElevated,
                        enabledBorder: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(FolioMetrics.midRadius),
                          borderSide: BorderSide(color: t.borderSubtle),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(FolioMetrics.midRadius),
                          borderSide: BorderSide(color: t.signalCoral),
                        ),
                        contentPadding: const EdgeInsets.all(12),
                      ),
                    ),
                    const SizedBox(height: 12),

                    Text(
                      l10n.adminQuoteAuthorRequiredLabel,
                      style: FolioTypography.mono(
                        fontWeight: FontWeight.w700,
                        fontSize: 10.5,
                        color: t.inkSecondary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    TextField(
                      controller: authorController,
                      style: FolioTypography.body(
                          fontSize: 14, color: t.inkPrimary),
                      decoration: InputDecoration(
                        hintText: l10n.adminQuoteAuthorHint,
                        hintStyle: FolioTypography.body(color: t.inkMuted),
                        filled: true,
                        fillColor: t.surfaceElevated,
                        enabledBorder: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(FolioMetrics.midRadius),
                          borderSide: BorderSide(color: t.borderSubtle),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(FolioMetrics.midRadius),
                          borderSide: BorderSide(color: t.signalCoral),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 10),
                      ),
                    ),
                    const SizedBox(height: 12),

                    Text(
                      l10n.adminQuoteBookTitleLabel,
                      style: FolioTypography.mono(
                        fontWeight: FontWeight.w700,
                        fontSize: 10.5,
                        color: t.inkSecondary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    TextField(
                      controller: storyTitleController,
                      style: FolioTypography.body(
                          fontSize: 14, color: t.inkPrimary),
                      decoration: InputDecoration(
                        hintText: l10n.adminQuoteBookTitleHint,
                        hintStyle: FolioTypography.body(color: t.inkMuted),
                        filled: true,
                        fillColor: t.surfaceElevated,
                        enabledBorder: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(FolioMetrics.midRadius),
                          borderSide: BorderSide(color: t.borderSubtle),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(FolioMetrics.midRadius),
                          borderSide: BorderSide(color: t.signalCoral),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 10),
                      ),
                    ),
                    const SizedBox(height: 14),

                    Text(
                      l10n.adminQuotePublishModeUpper,
                      style: FolioTypography.mono(
                        fontWeight: FontWeight.w700,
                        fontSize: 10.5,
                        color: t.inkSecondary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ...[
                      (
                        _QuotePublishMode.pool,
                        l10n.adminQuoteModePool,
                        l10n.adminQuoteModePoolDesc
                      ),
                      (
                        _QuotePublishMode.todayOnly,
                        l10n.adminQuoteModeToday,
                        l10n.adminQuoteModeTodayDesc
                      ),
                      (
                        _QuotePublishMode.permanent,
                        l10n.adminQuoteModePin,
                        l10n.adminQuoteModePinDesc
                      ),
                    ].map((opt) {
                      final isSel = publishMode == opt.$1;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: FolioBentoCard(
                          onTap: () =>
                              setDialogState(() => publishMode = opt.$1),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 10),
                          borderRadius: FolioMetrics.midRadius,
                          backgroundColor: isSel
                              ? t.signalCoral.withValues(alpha: 0.10)
                              : t.surfaceElevated,
                          borderColor:
                              isSel ? t.signalCoral : t.borderSubtle,
                          child: Row(
                            children: [
                              Icon(
                                isSel
                                    ? Icons.radio_button_checked_rounded
                                    : Icons.radio_button_off_rounded,
                                size: 18,
                                color: isSel ? t.signalCoral : t.inkMuted,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      opt.$2,
                                      style: FolioTypography.body(
                                        fontWeight: FontWeight.w700,
                                        fontSize: 13,
                                        color: isSel
                                            ? t.signalCoral
                                            : t.inkPrimary,
                                      ),
                                    ),
                                    Text(
                                      opt.$3,
                                      style: FolioTypography.body(
                                        fontSize: 11,
                                        color: t.inkSecondary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                    const SizedBox(height: 14),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        FolioTactileButton(
                          label: l10n.cancel,
                          variant: FolioButtonVariant.outlineHairline,
                          height: 42,
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          onPressed: () => Navigator.pop(ctx),
                        ),
                        const SizedBox(width: 8),
                        FolioTactileButton(
                          label: publishMode == _QuotePublishMode.pool
                              ? l10n.adminQuoteSavePoolBtn
                              : l10n.adminQuoteSavePublishBtn,
                          leadingIcon: Icons.check_rounded,
                          variant: FolioButtonVariant.primaryCoral,
                          phase: isSaving
                              ? FolioButtonPhase.loading
                              : FolioButtonPhase.idle,
                          height: 42,
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          onPressed: isSaving
                              ? null
                              : () async {
                                  final quoteText = quoteController.text.trim();
                                  final authorText =
                                      authorController.text.trim();
                                  final storyText =
                                      storyTitleController.text.trim();

                                  if (quoteText.isEmpty || authorText.isEmpty) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                            l10n.adminQuoteNeedTextAuthor),
                                        backgroundColor: t.signalCoral,
                                      ),
                                    );
                                    return;
                                  }

                                  setDialogState(() => isSaving = true);
                                  final messenger =
                                      ScaffoldMessenger.of(context);
                                  try {
                                    final currentUid = FirebaseAuth
                                            .instance.currentUser?.uid ??
                                        'admin';

                                    final String docId = existingDoc?.id ??
                                        _firestore
                                            .collection('daily_quotes')
                                            .doc()
                                            .id;

                                    final Map<String, dynamic> quoteData = {
                                      'id': docId,
                                      'quote': quoteText,
                                      'author': authorText,
                                      'storyTitle': storyText.isEmpty
                                          ? 'Codex'
                                          : storyText,
                                      'storyId': selectedStoryId,
                                      'coverUrl': selectedCoverUrl,
                                      'language': selectedLang,
                                      'isActive': true,
                                      'updatedAt': FieldValue.serverTimestamp(),
                                    };

                                    if (existingDoc == null) {
                                      quoteData['createdAt'] =
                                          FieldValue.serverTimestamp();
                                      quoteData['addedBy'] = currentUid;
                                    }

                                    await _firestore
                                        .collection('daily_quotes')
                                        .doc(docId)
                                        .set(quoteData, SetOptions(merge: true));

                                    if (publishMode != _QuotePublishMode.pool) {
                                      await _publishQuoteData(
                                        docId: docId,
                                        quoteLang: selectedLang,
                                        quote: quoteText,
                                        author: authorText,
                                        storyTitle: storyText.isEmpty
                                            ? 'Codex'
                                            : storyText,
                                        storyId: selectedStoryId,
                                        coverUrl: selectedCoverUrl,
                                        mode: publishMode,
                                      );
                                    }

                                    if (ctx.mounted) Navigator.pop(ctx);
                                    await _loadAll(reset: true);
                                    if (mounted) {
                                      messenger.showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            publishMode ==
                                                    _QuotePublishMode.pool
                                                ? l10n.adminQuoteSavedPoolMsg
                                                : l10n.adminQuotePublishedForLangMsg(_getLanguageName(selectedLang)),
                                          ),
                                          backgroundColor: t.statusSuccess,
                                        ),
                                      );
                                    }
                                  } catch (e) {
                                    if (mounted) {
                                      messenger.showSnackBar(
                                        SnackBar(
                                          content: Text(l10n.hataE1(e)),
                                          backgroundColor: t.statusDanger,
                                        ),
                                      );
                                    }
                                  } finally {
                                    if (mounted) {
                                      setDialogState(() => isSaving = false);
                                    }
                                  }
                                },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    ).whenComplete(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        quoteController.dispose();
        authorController.dispose();
        storyTitleController.dispose();
      });
    });
  }

  // --- LANGUAGE SELECTOR BAR (ALL 60 SYSTEM LANGUAGES + SEARCH MODAL) ---
  Widget _buildLanguageSelectorBar(FolioTokens t) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.adminQuoteTargetDeviceHeader,
                    style: FolioTypography.mono(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: t.inkSecondary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    l10n.adminQuoteRotationNote,
                    style:
                        FolioTypography.body(fontSize: 11.5, color: t.inkMuted),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            FolioTactileButton(
              label: l10n.adminQuote60LangsBadge,
              leadingIcon: Icons.translate_rounded,
              variant: FolioButtonVariant.outlineHairline,
              height: 36,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              onPressed: _openLanguagePickerModal,
            ),
          ],
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 38,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: _filterCodes.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final code = _filterCodes[index];
              final isSelected = _selectedLangCode == code;

              return InkWell(
                onTap: () {
                  if (_selectedLangCode == code) return;
                  setState(() => _selectedLangCode = code);
                  _loadAll(reset: true);
                },
                borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: isSelected ? t.contrastBlock : t.surfaceCard,
                    borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                    border: Border.all(
                      color: isSelected ? t.signalCoral : t.borderSubtle,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(_getLanguageFlag(code),
                          style: const TextStyle(fontSize: 14)),
                      const SizedBox(width: 6),
                      Text(
                        _getLanguageName(code),
                        style: FolioTypography.body(
                          fontSize: 12,
                          fontWeight:
                              isSelected ? FontWeight.w700 : FontWeight.w500,
                          color: isSelected ? t.contrastInk : t.inkPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // --- FIRESTORE ERROR CARD ---
  Widget _buildFirestoreErrorCard(String errorMsg, FolioTokens t) {
    return FolioBentoCard(
      padding: const EdgeInsets.all(16),
      borderRadius: FolioMetrics.outerRadius,
      backgroundColor: t.surfaceCard,
      borderColor: t.statusWarning,
      enableHaptics: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.security_rounded, color: t.statusWarning, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l10n.adminFirestoreRuleTitle,
                  style: FolioTypography.display(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: t.inkPrimary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            errorMsg,
            style: FolioTypography.body(fontSize: 11.5, color: t.inkSecondary),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 10),
          FolioTactileButton(
            label: l10n.adminCopyRuleBtn,
            leadingIcon: Icons.copy_rounded,
            variant: FolioButtonVariant.outlineHairline,
            height: 36,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            onPressed: () {
              Clipboard.setData(const ClipboardData(
                text:
                    "match /daily_quotes/{quoteId} {\n  allow read: if true;\n  allow write: if isAdmin();\n}",
              ));
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(l10n.adminRuleCopiedMsg),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  List<QueryDocumentSnapshot> _sortPoolDocs(List<QueryDocumentSnapshot> docs) {
    final sorted = List<QueryDocumentSnapshot>.from(docs);
    sorted.sort((a, b) {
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
    return sorted;
  }

  _PreviewQuote _resolvePreviewQuote({
    required String targetLang,
    required Map<String, dynamic>? rootData,
    required List<QueryDocumentSnapshot> langDocs,
  }) {
    final languages = rootData?['languages'] as Map<String, dynamic>?;
    final langData =
        (languages != null && languages[targetLang] is Map<String, dynamic>)
            ? languages[targetLang] as Map<String, dynamic>
            : null;

    final bool isLive = langData != null
        ? (langData['isActive'] ?? true) == true
        : (rootData?['isActive'] ?? true) == true;

    final String todayKey = LiteraryDailyQuotes.todayDateKey();
    final Map<String, dynamic>? overrideSrc = langData ??
        ((targetLang == 'tr' &&
                (rootData?['isPermanentPin'] == true ||
                    rootData?['overrideDate'] == todayKey))
            ? rootData
            : null);

    if (overrideSrc != null) {
      final bool isPerm = overrideSrc['isPermanentPin'] == true;
      final bool isToday = overrideSrc['overrideDate'] == todayKey;
      final String? overrideQuote = overrideSrc['quote'] as String?;
      if ((isPerm || isToday) &&
          overrideQuote != null &&
          overrideQuote.trim().isNotEmpty) {
        return _PreviewQuote(
          quote: overrideQuote.trim(),
          author: (overrideSrc['author'] ?? l10n.bilinmeyenYazar).toString(),
          storyTitle: (overrideSrc['storyTitle'] ?? 'Codex').toString(),
          storyId: overrideSrc['storyId'] as String?,
          isLive: isLive,
          isTodayOverride: isToday,
          isPermanentPin: isPerm,
          activeIndex: 0,
          poolLength: langDocs.isEmpty ? 1 : langDocs.length,
          activeDocId: overrideSrc['quoteId'] as String?,
        );
      }
    }

    final sortedDocs = _sortPoolDocs(langDocs);
    final List<({String id, String quote, String author, String storyTitle, String? storyId})>
        candidates = [];

    for (final doc in sortedDocs) {
      final d = doc.data() as Map<String, dynamic>;
      final q = (d['quote'] as String?)?.trim() ?? '';
      if (q.isEmpty) continue;
      candidates.add((
        id: doc.id,
        quote: q,
        author: (d['author'] as String?)?.trim() ?? '',
        storyTitle: (d['storyTitle'] as String?)?.trim() ?? 'Codex',
        storyId: d['storyId'] as String?,
      ));
    }

    if (candidates.isEmpty) {
      return _PreviewQuote(
        quote: l10n.adminQuoteNoLiveYet,
        author: 'Codex',
        storyTitle: l10n.adminQuoteStartRotationHint,
        storyId: null,
        isLive: false,
        isTodayOverride: false,
        isPermanentPin: false,
        activeIndex: 0,
        poolLength: 0,
        activeDocId: null,
      );
    }

    final idx = LiteraryDailyQuotes.currentDaySeed() % candidates.length;
    final picked = candidates[idx];
    return _PreviewQuote(
      quote: picked.quote,
      author: picked.author,
      storyTitle: picked.storyTitle,
      storyId: picked.storyId,
      isLive: isLive,
      isTodayOverride: false,
      isPermanentPin: false,
      activeIndex: idx,
      poolLength: candidates.length,
      activeDocId: picked.id.isNotEmpty ? picked.id : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = context.folio;
    final targetLang = _selectedLangCode == 'all' ? 'tr' : _selectedLangCode;
    final sortedDocs = _sortPoolDocs(_poolDocs);
    final activeForSelected = _selectedLangCode == 'all'
        ? null
        : _resolvePreviewQuote(
            targetLang: _selectedLangCode,
            rootData: _configData,
            langDocs: sortedDocs,
          );

    return RefreshIndicator(
      color: t.signalCoral,
      onRefresh: () => _loadAll(reset: true),
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildLanguageSelectorBar(t),
            const SizedBox(height: 14),

            _buildLivePreviewCard(t, targetLang),
            const SizedBox(height: 16),

            // Live Firestore Quotes Pool Header
            FolioBentoCard(
              padding: const EdgeInsets.all(14),
              borderRadius: FolioMetrics.outerRadius,
              backgroundColor: t.surfaceCard,
              enableHaptics: false,
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        FolioMonoBadge(
                          label: l10n.adminQuotePoolHeaderBadge,
                          backgroundColor: t.petrolTeal.withValues(alpha: 0.14),
                          textColor: t.petrolTeal,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          _selectedLangCode == 'all'
                              ? l10n.adminQuoteLiveAllLangs
                              : l10n.adminQuoteLivePoolLang(
                                  _getLanguageFlag(_selectedLangCode),
                                  _getLanguageName(_selectedLangCode),
                                ),
                          style: FolioTypography.display(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: t.inkPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  FolioTactileButton(
                    label: l10n.adminNewShortBtn,
                    leadingIcon: Icons.add_rounded,
                    variant: FolioButtonVariant.primaryCoral,
                    height: 38,
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    onPressed: () => _showQuoteDialog(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            if (_loadError != null)
              _buildFirestoreErrorCard(_loadError!, t)
            else if (_loading)
              const SearchResultSkeleton(count: 4)
            else if (sortedDocs.isEmpty)
              FolioBentoCard(
                padding: const EdgeInsets.all(20),
                borderRadius: FolioMetrics.midRadius,
                backgroundColor: t.surfaceCard,
                enableHaptics: false,
                child: Center(
                  child: Text(
                    l10n.adminQuoteEmptyPoolMsg,
                    textAlign: TextAlign.center,
                    style: FolioTypography.body(
                      fontSize: 13,
                      color: t.inkSecondary,
                    ),
                  ),
                ),
              )
            else ...[
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: sortedDocs.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final doc = sortedDocs[index];
                  final docData = doc.data() as Map<String, dynamic>;
                  final isCurrentToday = activeForSelected != null &&
                      ((activeForSelected.activeDocId == doc.id) ||
                          (activeForSelected.quote ==
                              (docData['quote'] ?? '').toString().trim()));
                  return _buildQuotePoolCard(
                    doc: doc,
                    t: t,
                    isShowingToday: isCurrentToday,
                    isPinned: isCurrentToday &&
                        (activeForSelected.isTodayOverride ||
                            activeForSelected.isPermanentPin),
                  );
                },
              ),
              if (_hasMore)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Center(
                    child: OutlinedButton.icon(
                      onPressed:
                          _loadingMore ? null : () => _loadQuotesPage(),
                      icon: _loadingMore
                          ? const SizedBox(
                              width: 14,
                              height: 14,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.expand_more_rounded),
                      label: Text(l10n.loadMore),
                    ),
                  ),
                ),
            ],
          ],
        ),
      ),
    );
  }

  // --- LIVE PREVIEW CARD (ZERO LIVE STREAMS) ---
  Widget _buildLivePreviewCard(FolioTokens t, String targetLang) {
    if (_loadError != null) {
      return _buildFirestoreErrorCard(_loadError!, t);
    }

    final preview = _resolvePreviewQuote(
      targetLang: targetLang,
      rootData: _configData,
      langDocs: _previewLangDocs,
    );

    final bool isOverride = preview.isTodayOverride || preview.isPermanentPin;

    final String statusLabel = !preview.isLive
        ? l10n.adminQuoteStatusHidden
        : preview.isPermanentPin
            ? l10n.adminQuoteStatusPinned
            : preview.isTodayOverride
                ? l10n.adminQuoteStatusToday
                : '${l10n.adminQuoteLiveTodayBadge} · ${preview.activeIndex + 1}/${preview.poolLength}';

    final Color statusColor = !preview.isLive
        ? t.statusDanger
        : (isOverride ? t.signalCoral : t.statusSuccess);

    return FolioBentoCard(
      padding: const EdgeInsets.all(16),
      borderRadius: FolioMetrics.outerRadius,
      backgroundColor: t.contrastBlock,
      borderColor: t.signalCoral.withValues(alpha: 0.45),
      enableHaptics: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(_getLanguageFlag(targetLang),
                  style: const TextStyle(fontSize: 16)),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  l10n.adminQuoteTodayBroadcastLabel(
                    folioUpper(context, _getLanguageName(targetLang)),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: FolioTypography.mono(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: t.contrastInk.withValues(alpha: 0.75),
                  ),
                ),
              ),
              FolioMonoBadge(
                label: statusLabel,
                backgroundColor: statusColor.withValues(alpha: 0.20),
                textColor: statusColor,
                borderColor: statusColor.withValues(alpha: 0.45),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.only(left: 12),
            decoration: BoxDecoration(
              border: Border(
                left: BorderSide(color: t.signalCoral, width: 2.5),
              ),
            ),
            child: Text(
              preview.quote,
              style: GoogleFonts.merriweather(
                fontSize: 15,
                fontStyle: FontStyle.italic,
                color: t.contrastInk,
                height: 1.45,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      preview.author,
                      style: FolioTypography.display(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w800,
                        color: t.contrastInk,
                      ),
                    ),
                    Text(
                      preview.storyTitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: FolioTypography.body(
                        fontSize: 11.5,
                        color: t.contrastInk.withValues(alpha: 0.72),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              if (isOverride)
                FolioTactileButton(
                  label: l10n.adminQuoteReturnAutoBtn,
                  leadingIcon: Icons.autorenew_rounded,
                  variant: FolioButtonVariant.petrolSecondary,
                  height: 36,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  onPressed: () => _enableAutoRotationForLang(targetLang),
                ),
              FolioTactileButton(
                label: preview.isLive
                    ? l10n.adminQuoteRemoveLangBtn
                    : l10n.adminQuotePublishLangBtn,
                leadingIcon: preview.isLive
                    ? Icons.visibility_off_rounded
                    : Icons.visibility_rounded,
                variant: preview.isLive
                    ? FolioButtonVariant.outlineHairline
                    : FolioButtonVariant.primaryCoral,
                height: 36,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                onPressed: () =>
                    _togglePublishStatusForLang(targetLang, preview.isLive),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // --- QUOTE POOL ITEM CARD ---
  Widget _buildQuotePoolCard({
    required DocumentSnapshot doc,
    required FolioTokens t,
    required bool isShowingToday,
    required bool isPinned,
  }) {
    final data = doc.data() as Map<String, dynamic>;
    final String quote = data['quote'] ?? '';
    final String author = data['author'] ?? l10n.bilinmeyenYazar;
    final String storyTitle = data['storyTitle'] ?? '';
    final String quoteLang = (data['language'] as String?)?.toLowerCase() ?? 'tr';
    final String? coverUrl = data['coverUrl'] as String?;

    return FolioBentoCard(
      padding: const EdgeInsets.all(14),
      borderRadius: FolioMetrics.midRadius,
      backgroundColor: t.surfaceCard,
      borderColor: isShowingToday ? t.signalCoral : t.borderSubtle,
      enableHaptics: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              FolioMonoBadge(
                label: '${_getLanguageFlag(quoteLang)} ${folioUpper(context, quoteLang)}',
                backgroundColor: t.petrolTeal.withValues(alpha: 0.14),
                textColor: t.petrolTeal,
              ),
              if (isShowingToday) ...[
                const SizedBox(width: 6),
                FolioMonoBadge(
                  label: isPinned ? l10n.adminQuotePinnedTodayBadge : l10n.adminQuoteLiveTodayBadge,
                  backgroundColor: t.signalCoral.withValues(alpha: 0.14),
                  textColor: t.signalCoral,
                ),
              ],
              const Spacer(),
              FolioIconButton(
                icon: Icons.edit_outlined,
                size: 34,
                tooltip: l10n.edit,
                onPressed: () => _showQuoteDialog(
                  existingDoc: doc,
                  initialMode: isPinned
                      ? _QuotePublishMode.todayOnly
                      : _QuotePublishMode.pool,
                ),
              ),
              const SizedBox(width: 4),
              FolioIconButton(
                icon: Icons.delete_outline_rounded,
                size: 34,
                iconColor: t.statusDanger,
                tooltip: l10n.deleteAction,
                onPressed: () => _deleteQuote(doc.id),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            quote,
            style: GoogleFonts.merriweather(
              fontSize: 14,
              fontStyle: FontStyle.italic,
              color: t.inkPrimary,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    if (coverUrl != null && coverUrl.isNotEmpty) ...[
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: CachedNetworkImage(
                          imageUrl: coverUrl,
                          width: 24,
                          height: 32,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 8),
                    ],
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            author,
                            style: FolioTypography.body(
                              fontWeight: FontWeight.w700,
                              fontSize: 12.5,
                              color: t.inkPrimary,
                            ),
                          ),
                          Text(
                            storyTitle,
                            style: FolioTypography.body(
                              fontSize: 11.5,
                              color: t.inkSecondary,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              PopupMenuButton<_QuotePublishMode>(
                onSelected: (mode) => _publishFromDoc(doc, mode: mode),
                color: t.surfaceCard,
                itemBuilder: (ctx) => [
                  PopupMenuItem(
                    value: _QuotePublishMode.todayOnly,
                    child: Text(
                      l10n.adminQuotePublishTodayMenu,
                      style: FolioTypography.body(color: t.inkPrimary),
                    ),
                  ),
                  PopupMenuItem(
                    value: _QuotePublishMode.permanent,
                    child: Text(
                      l10n.adminQuoteModePin,
                      style: FolioTypography.body(color: t.inkPrimary),
                    ),
                  ),
                ],
                child: Container(
                  height: 34,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: isShowingToday ? t.surfaceElevated : t.signalCoral,
                    borderRadius:
                        BorderRadius.circular(FolioMetrics.midRadius - 2),
                    border: Border.all(
                      color: isShowingToday ? t.borderSubtle : t.signalCoral,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        isShowingToday
                            ? Icons.check_circle_rounded
                            : Icons.rocket_launch_rounded,
                        size: 14,
                        color: isShowingToday ? t.statusSuccess : Colors.white,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        isShowingToday ? l10n.adminQuoteLiveShort : l10n.publish,
                        style: FolioTypography.mono(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          color: isShowingToday ? t.inkPrimary : Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
