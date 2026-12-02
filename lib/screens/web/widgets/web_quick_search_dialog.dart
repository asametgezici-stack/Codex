import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/common/codex_cached_image.dart';
import '../story_detail/web_story_detail_screen.dart';
import '../../../../utils/web_url_helper.dart';

class WebQuickSearchDialog extends StatefulWidget {
  const WebQuickSearchDialog({super.key});

  static Future<void> show(BuildContext context) {
    return showDialog(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.65),
      builder: (_) => const WebQuickSearchDialog(),
    );
  }

  @override
  State<WebQuickSearchDialog> createState() => _WebQuickSearchDialogState();
}

class _WebQuickSearchDialogState extends State<WebQuickSearchDialog> {
  final TextEditingController _searchCtrl = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  List<QueryDocumentSnapshot> _results = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> _performSearch(String query) async {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) {
      if (mounted) setState(() => _results = []);
      return;
    }
    setState(() => _isLoading = true);

    try {
      final snap = await FirebaseFirestore.instance
          .collection('stories')
          .where('isPublished', isEqualTo: true)
          .limit(20)
          .get();

      if (!mounted) return;

      final filtered = snap.docs.where((doc) {
        final data = doc.data();
        final title = (data['title'] ?? '').toString().toLowerCase();
        final author = (data['authorName'] ?? '').toString().toLowerCase();
        final category = (data['category'] ?? '').toString().toLowerCase();
        return title.contains(q) || author.contains(q) || category.contains(q);
      }).toList();

      setState(() {
        _results = filtered;
        _isLoading = false;
      });
    } catch (_) {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _openStory(QueryDocumentSnapshot doc) {
    Navigator.of(context).pop();
    final data = doc.data() as Map<String, dynamic>;
    final sId = doc.id;
    final title = data['title'] ?? '';
    final cover = data['coverUrl'] ?? '';

    WebUrlHelper.setUrl('/story?id=$sId&title=${Uri.encodeComponent(title)}');
    WebUrlHelper.setTitle('$title - Codex');

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => WebStoryDetailScreen(
          storyId: sId,
          storyTitle: title,
          imageUrl: cover,
        ),
      ),
    ).then((_) {
      WebUrlHelper.setUrl('/');
      WebUrlHelper.setTitle('Codex');
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = CodexTokens.of(context);

    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.escape): () {
          Navigator.of(context).pop();
        },
      },
      child: Center(
        child: Container(
          width: 680,
          constraints: const BoxConstraints(maxHeight: 520),
          margin: const EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            color: t.surfaceCard,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: t.borderSubtle,
              width: 1.2,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.32),
                blurRadius: 32,
                offset: const Offset(0, 16),
              ),
              BoxShadow(
                color: t.accentPrimary.withValues(alpha: 0.08),
                blurRadius: 24,
              ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Search header input
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 16, 12),
                  child: Row(
                    children: [
                      Icon(Icons.search_rounded, color: t.accentPrimary, size: 24),
                      const SizedBox(width: 14),
                      Expanded(
                        child: TextField(
                          controller: _searchCtrl,
                          focusNode: _focusNode,
                          onChanged: _performSearch,
                          style: GoogleFonts.outfit(
                            fontSize: 18,
                            color: t.textPrimary,
                          ),
                          decoration: InputDecoration(
                            hintText: l10n.searchPlaceholder,
                            hintStyle: GoogleFonts.outfit(
                              fontSize: 16,
                              color: t.textMuted,
                            ),
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                      if (_isLoading)
                        SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: t.accentPrimary,
                          ),
                        )
                      else
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: t.surfaceElevated,
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(color: t.borderSubtle),
                          ),
                          child: Text(
                            'ESC',
                            style: GoogleFonts.outfit(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: t.textSecondary,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                Divider(
                  height: 1,
                  color: t.borderSubtle,
                ),

                // Results list or Empty/Hints
                Flexible(
                  child: _results.isEmpty
                      ? Padding(
                          padding: const EdgeInsets.all(32),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.auto_stories_outlined,
                                size: 40,
                                color: t.textMuted,
                              ),
                              const SizedBox(height: 12),
                              Text(
                                _searchCtrl.text.isEmpty
                                    ? l10n.searchPlaceholder
                                    : l10n.noResultsFound,
                                style: GoogleFonts.outfit(
                                  fontSize: 14,
                                  color: t.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        )
                      : ListView.separated(
                          shrinkWrap: true,
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          itemCount: _results.length,
                          separatorBuilder: (_, __) => Divider(
                            height: 1,
                            indent: 68,
                            color: t.borderSubtle,
                          ),
                          itemBuilder: (context, index) {
                            final doc = _results[index];
                            final data = doc.data() as Map<String, dynamic>;
                            final title = data['title'] ?? '';
                            final author = data['authorName'] ?? '';
                            final cover = (data['coverUrl'] ?? '').toString();

                            return ListTile(
                              onTap: () => _openStory(doc),
                              hoverColor: t.accentPrimary.withValues(alpha: 0.1),
                              contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 20, vertical: 4),
                              leading: CodexCachedImage(
                                imageUrl: cover,
                                width: 36,
                                height: 48,
                                fit: BoxFit.cover,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              title: Text(
                                title,
                                style: GoogleFonts.outfit(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: t.textPrimary,
                                ),
                              ),
                              subtitle: Text(
                                author,
                                style: GoogleFonts.outfit(
                                  fontSize: 13,
                                  color: t.textSecondary,
                                ),
                              ),
                              trailing: Icon(
                                Icons.chevron_right_rounded,
                                size: 20,
                                color: t.accentPrimary,
                              ),
                            );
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
}
