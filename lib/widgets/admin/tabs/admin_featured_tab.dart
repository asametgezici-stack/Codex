import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';

import '../../../providers/locale_provider.dart';
import '../../mobile/folio_bento.dart';
import '../../skeleton/skeleton_loaders.dart';

class AdminFeaturedTab extends StatefulWidget {
  final bool isFixingData;
  final Future<void> Function(String, List<String>) onCleanup;
  final Future<bool> Function(String, String, List<dynamic>) onToggle;

  const AdminFeaturedTab({
    super.key,
    required this.isFixingData,
    required this.onCleanup,
    required this.onToggle,
  });

  @override
  State<AdminFeaturedTab> createState() => _AdminFeaturedTabState();
}

class _AdminFeaturedTabState extends State<AdminFeaturedTab> {
  static const int _pageSize = 30;

  AppLocalizations get l10n => AppLocalizations.of(context)!;

  final TextEditingController _searchCtrl = TextEditingController();
  Timer? _searchDebounce;

  String _bookSearchQuery = '';
  String _selectedLanguage = 'tr';
  Map<String, List<String>> _featuredByLang = {};
  final List<Map<String, dynamic>> _stories = [];
  DocumentSnapshot<Map<String, dynamic>>? _lastDoc;
  bool _loading = true;
  bool _loadingMore = false;
  bool _searchingServer = false;
  bool _hasMore = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadAll(reset: true);
  }

  @override
  void dispose() {
    _searchDebounce?.cancel();
    _searchCtrl.dispose();
    super.dispose();
  }

  List<String> get _currentFeaturedIds =>
      List<String>.from(_featuredByLang[_selectedLanguage] ?? const <String>[]);

  Future<void> _loadFeaturedConfig() async {
    final snap = await FirebaseFirestore.instance
        .collection('app_config')
        .doc('featured')
        .get();
    final data = snap.data() ?? <String, dynamic>{};
    final map = <String, List<String>>{};
    data.forEach((key, value) {
      if (value is List) {
        map[key] = value.map((e) => e.toString()).toList();
      }
    });
    if (mounted) {
      setState(() => _featuredByLang = map);
    }
  }

  Future<void> _loadAll({bool reset = false}) async {
    if (reset && mounted) {
      setState(() {
        _loading = true;
        _error = null;
        _stories.clear();
        _lastDoc = null;
        _hasMore = true;
      });
    }
    try {
      await _loadFeaturedConfig();
      if (_bookSearchQuery.trim().isNotEmpty) {
        await _runServerStorySearch(_bookSearchQuery.trim());
      } else {
        await _loadStoriesPage(reset: true);
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = e.toString();
          _loading = false;
        });
      }
    }
  }

  Future<void> _loadStoriesPage({bool reset = false}) async {
    if (!reset && (_loadingMore || !_hasMore)) return;
    if (!reset && mounted) setState(() => _loadingMore = true);
    try {
      Query<Map<String, dynamic>> q = FirebaseFirestore.instance
          .collection('stories')
          .where('language', isEqualTo: _selectedLanguage)
          .orderBy('createdAt', descending: true);
      if (!reset && _lastDoc != null) {
        q = q.startAfterDocument(_lastDoc!);
      }
      QuerySnapshot<Map<String, dynamic>> snap;
      try {
        snap = await q.limit(_pageSize).get();
      } catch (_) {
        // Fallback if composite index for (language, createdAt) is missing
        Query<Map<String, dynamic>> fallback = FirebaseFirestore.instance
            .collection('stories')
            .orderBy('createdAt', descending: true);
        if (!reset && _lastDoc != null) {
          fallback = fallback.startAfterDocument(_lastDoc!);
        }
        snap = await fallback.limit(_pageSize).get();
      }
      if (!mounted) return;
      final items = snap.docs
          .map((d) => <String, dynamic>{'id': d.id, ...d.data()})
          .toList();
      setState(() {
        if (reset) _stories.clear();
        _stories.addAll(items);
        _lastDoc = snap.docs.isNotEmpty ? snap.docs.last : _lastDoc;
        _hasMore = snap.docs.length == _pageSize;
        _loading = false;
        _loadingMore = false;
        _error = null;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.toString();
        _loading = false;
        _loadingMore = false;
      });
    }
  }

  Future<void> _runServerStorySearch(String query) async {
    if (mounted) {
      setState(() {
        _searchingServer = true;
        _error = null;
      });
    }
    try {
      final res = await FirebaseFunctions.instanceFor(region: 'us-central1')
          .httpsCallable('adminSearchDirectory')
          .call({'target': 'stories', 'query': query, 'limit': _pageSize});
      final raw = (res.data as Map?)?['items'] as List? ?? const [];
      final items = raw
          .whereType<Map>()
          .map((e) => Map<String, dynamic>.from(e))
          .toList();
      if (!mounted) return;
      setState(() {
        _stories
          ..clear()
          ..addAll(items);
        _hasMore = false;
        _loading = false;
        _searchingServer = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _searchingServer = false;
        _loading = false;
        _error = e.toString();
      });
    }
  }

  void _onSearchChanged(String val) {
    final trimmed = val.trim();
    setState(() => _bookSearchQuery = trimmed);
    _searchDebounce?.cancel();
    _searchDebounce = Timer(const Duration(milliseconds: 350), () {
      if (!mounted) return;
      if (trimmed.isEmpty) {
        _loadStoriesPage(reset: true);
      } else {
        _runServerStorySearch(trimmed);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final currentFeaturedIds = _currentFeaturedIds;
    final targetLang = _selectedLanguage.toLowerCase();

    final filteredDocs = _stories.where((data) {
      final docLang =
          (data['language'] ?? 'tr').toString().trim().toLowerCase();
      if (_bookSearchQuery.isEmpty &&
          docLang.isNotEmpty &&
          docLang != targetLang) {
        return false;
      }
      if (_bookSearchQuery.isNotEmpty) {
        final q = _bookSearchQuery.toLowerCase();
        final title = (data['title'] ?? '').toString().toLowerCase();
        final author = (data['authorName'] ?? '').toString().toLowerCase();
        final id = (data['id'] ?? '').toString().toLowerCase();
        return title.contains(q) || author.contains(q) || id.contains(q);
      }
      return true;
    }).toList();

    return Column(
      children: [
        // 60-Language Selector
        SizedBox(
          height: 52,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
            itemCount: kSupportedLanguageCodes.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, idx) {
              final code = kSupportedLanguageCodes[idx];
              final label = kLanguageNames[code] ?? folioUpper(context, code);
              final isSelected = _selectedLanguage == code;
              return ChoiceChip(
                label: Text(label),
                selected: isSelected,
                onSelected: (val) {
                  if (val && _selectedLanguage != code) {
                    setState(() => _selectedLanguage = code);
                    if (_bookSearchQuery.isEmpty) {
                      _loadStoriesPage(reset: true);
                    }
                  }
                },
                selectedColor: Colors.orange,
                labelStyle: TextStyle(
                  color: isSelected ? Colors.white : null,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 4, 12, 8),
          child: TextField(
            controller: _searchCtrl,
            decoration: InputDecoration(
              labelText: l10n.searchBookTitle,
              prefixIcon: const Icon(Icons.search),
              suffixIcon: _searchingServer
                  ? const Padding(
                      padding: EdgeInsets.all(12),
                      child: SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    )
                  : (_bookSearchQuery.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear_rounded),
                          onPressed: () {
                            _searchCtrl.clear();
                            _onSearchChanged('');
                          },
                        )
                      : null),
              border: const OutlineInputBorder(),
            ),
            onChanged: _onSearchChanged,
            onSubmitted: (v) {
              _searchDebounce?.cancel();
              final t = v.trim();
              if (t.isEmpty) {
                _loadStoriesPage(reset: true);
              } else {
                _runServerStorySearch(t);
              }
            },
          ),
        ),
        if (currentFeaturedIds.isNotEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: widget.isFixingData
                    ? null
                    : () async {
                        final messenger = ScaffoldMessenger.of(context);
                        final clearedMsg = l10n.adminFeaturedCleared;
                        try {
                          await widget.onCleanup(
                            _selectedLanguage,
                            currentFeaturedIds,
                          );
                          await _loadFeaturedConfig();
                          messenger.showSnackBar(
                            SnackBar(
                              content: Text(clearedMsg),
                              backgroundColor: Colors.green,
                            ),
                          );
                        } catch (e) {
                          messenger.showSnackBar(
                            SnackBar(
                              content: Text(l10n.adminClearError(e.toString())),
                              backgroundColor: Colors.red,
                            ),
                          );
                        }
                      },
                icon: const Icon(Icons.cleaning_services, size: 18),
                label: Text(l10n.cleanupFeatured),
                style: OutlinedButton.styleFrom(foregroundColor: Colors.orange),
              ),
            ),
          ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Text(
            l10n.selectedlanguageVitrindekiKitapSayisi(
              _selectedLanguage,
              currentFeaturedIds.length,
            ),
            style: const TextStyle(
              fontSize: 12,
              color: Colors.grey,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const Divider(height: 1),
        Expanded(
          child: _loading
              ? const SearchResultSkeleton()
              : _error != null
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              l10n.adminStoriesLoadFailed(_error!),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 10),
                            OutlinedButton.icon(
                              onPressed: () => _loadAll(reset: true),
                              icon: const Icon(Icons.refresh_rounded),
                              label: Text(l10n.webAdminRefreshDataBtn),
                            ),
                          ],
                        ),
                      ),
                    )
                  : RefreshIndicator(
                      onRefresh: () => _loadAll(reset: true),
                      child: filteredDocs.isEmpty
                          ? ListView(
                              physics: const AlwaysScrollableScrollPhysics(),
                              children: [
                                const SizedBox(height: 80),
                                Center(child: Text(l10n.noRecordFound)),
                              ],
                            )
                          : ListView.builder(
                              physics: const AlwaysScrollableScrollPhysics(),
                              padding: const EdgeInsets.all(16),
                              itemCount:
                                  filteredDocs.length + (_hasMore ? 1 : 0),
                              itemBuilder: (context, index) {
                                if (index >= filteredDocs.length) {
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 12),
                                    child: Center(
                                      child: OutlinedButton.icon(
                                        onPressed: _loadingMore
                                            ? null
                                            : () => _loadStoriesPage(),
                                        icon: _loadingMore
                                            ? const SizedBox(
                                                width: 14,
                                                height: 14,
                                                child:
                                                    CircularProgressIndicator(
                                                        strokeWidth: 2),
                                              )
                                            : const Icon(
                                                Icons.expand_more_rounded),
                                        label: Text(l10n.loadMore),
                                      ),
                                    ),
                                  );
                                }
                                final data = filteredDocs[index];
                                final storyId = (data['id'] ?? '').toString();
                                final bool isSelected =
                                    currentFeaturedIds.contains(storyId);
                                final coverUrl =
                                    (data['coverUrl'] ?? '').toString();
                                return Card(
                                  color: isSelected
                                      ? Colors.green.withValues(alpha: 0.05)
                                      : null,
                                  shape: isSelected
                                      ? RoundedRectangleBorder(
                                          side: const BorderSide(
                                              color: Colors.green, width: 2),
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        )
                                      : null,
                                  child: ListTile(
                                    leading: ClipRRect(
                                      borderRadius: BorderRadius.circular(4),
                                      child: (coverUrl.startsWith('http') &&
                                              !coverUrl
                                                  .contains('picsum.photos'))
                                          ? Image.network(
                                              coverUrl,
                                              width: 40,
                                              height: 60,
                                              fit: BoxFit.cover,
                                              errorBuilder: (_, __, ___) =>
                                                  Container(
                                                width: 40,
                                                height: 60,
                                                color: Colors.grey[800],
                                                child: const Icon(Icons.book,
                                                    size: 20,
                                                    color: Colors.white38),
                                              ),
                                            )
                                          : Container(
                                              width: 40,
                                              height: 60,
                                              color: Colors.grey[800],
                                              child: const Icon(Icons.book,
                                                  size: 20,
                                                  color: Colors.white38),
                                            ),
                                    ),
                                    title: Text(
                                      (data['title'] ?? l10n.basliksiz)
                                          .toString(),
                                      style: TextStyle(
                                        fontWeight: isSelected
                                            ? FontWeight.bold
                                            : FontWeight.normal,
                                      ),
                                    ),
                                    subtitle: Text(
                                      '${l10n.authorLabel}: ${data['authorName'] ?? l10n.unknown}',
                                    ),
                                    trailing: isSelected
                                        ? TextButton.icon(
                                            onPressed: () async {
                                              final messenger =
                                                  ScaffoldMessenger.of(context);
                                              try {
                                                await widget.onToggle(
                                                  _selectedLanguage,
                                                  storyId,
                                                  currentFeaturedIds,
                                                );
                                                await _loadFeaturedConfig();
                                              } catch (e) {
                                                messenger.showSnackBar(
                                                  SnackBar(
                                                    content: Text(l10n
                                                        .adminFeaturedUpdateFailed(
                                                            e.toString())),
                                                    backgroundColor: Colors.red,
                                                  ),
                                                );
                                              }
                                            },
                                            icon: const Icon(Icons.remove,
                                                color: Colors.red),
                                            label: Text(
                                              l10n.remove,
                                              style: const TextStyle(
                                                color: Colors.red,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          )
                                        : ElevatedButton(
                                            onPressed: currentFeaturedIds
                                                        .length <
                                                    5
                                                ? () async {
                                                    final messenger =
                                                        ScaffoldMessenger.of(
                                                            context);
                                                    try {
                                                      await widget.onToggle(
                                                        _selectedLanguage,
                                                        storyId,
                                                        currentFeaturedIds,
                                                      );
                                                      await _loadFeaturedConfig();
                                                    } catch (e) {
                                                      messenger.showSnackBar(
                                                        SnackBar(
                                                          content: Text(l10n
                                                              .adminFeaturedAddError(
                                                                  e
                                                                      .toString())),
                                                          backgroundColor:
                                                              Colors.red,
                                                        ),
                                                      );
                                                    }
                                                  }
                                                : null,
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: Colors.orange,
                                            ),
                                            child: Text(
                                              l10n.addToShowcase,
                                              style: const TextStyle(
                                                color: Colors.white,
                                                fontSize: 12,
                                              ),
                                            ),
                                          ),
                                  ),
                                );
                              },
                            ),
                    ),
        ),
      ],
    );
  }
}
