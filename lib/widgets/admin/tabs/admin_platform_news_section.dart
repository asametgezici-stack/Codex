import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../../../providers/locale_provider.dart';
import '../../../services/platform_announcement_service.dart';
import '../../mobile/folio_bento.dart';
import '../../skeleton/skeleton_loaders.dart';

/// Admin CRUD panel for `platform_announcements` (the 60-language Updates & News
/// feed shown inside the drawer), with automatic 60-language translation and an
/// optional localized broadcast push notification toggle.
class AdminPlatformNewsSection extends StatefulWidget {
  const AdminPlatformNewsSection({super.key});

  @override
  State<AdminPlatformNewsSection> createState() =>
      _AdminPlatformNewsSectionState();
}

class _AdminPlatformNewsSectionState extends State<AdminPlatformNewsSection> {
  static const int _pageSize = 30;

  final PlatformAnnouncementService _service =
      PlatformAnnouncementService.instance;

  final List<PlatformAnnouncement> _items = [];
  DocumentSnapshot<Map<String, dynamic>>? _lastDoc;
  bool _loading = true;
  bool _loadingMore = false;
  bool _hasMore = true;

  @override
  void initState() {
    super.initState();
    _loadPage(reset: true);
  }

  Future<void> _loadPage({bool reset = false}) async {
    if (!reset && (_loadingMore || !_hasMore)) return;
    if (mounted) {
      setState(() {
        if (reset) {
          _loading = true;
          _items.clear();
          _lastDoc = null;
          _hasMore = true;
        } else {
          _loadingMore = true;
        }
      });
    }
    try {
      Query<Map<String, dynamic>> q = FirebaseFirestore.instance
          .collection('platform_announcements')
          .orderBy('createdAt', descending: true);
      if (!reset && _lastDoc != null) {
        q = q.startAfterDocument(_lastDoc!);
      }
      final snap = await q.limit(_pageSize).get();
      if (!mounted) return;
      final loaded =
          snap.docs.map((d) => PlatformAnnouncement.fromFirestore(d)).toList();
      setState(() {
        if (reset) _items.clear();
        _items.addAll(loaded);
        _lastDoc = snap.docs.isNotEmpty ? snap.docs.last : _lastDoc;
        _hasMore = snap.docs.length == _pageSize;
        _loading = false;
        _loadingMore = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _loadingMore = false;
      });
    }
  }

  void _openEditorDialog({PlatformAnnouncement? existing}) {
    final titleCtrl = TextEditingController(text: existing?.title ?? '');
    final bodyCtrl = TextEditingController(text: existing?.body ?? '');
    final versionCtrl = TextEditingController(text: existing?.versionTag ?? '');
    final imageCtrl = TextEditingController(text: existing?.imageUrl ?? '');
    final actionUrlCtrl = TextEditingController(text: existing?.actionUrl ?? '');
    final actionLabelCtrl =
        TextEditingController(text: existing?.actionLabel ?? '');

    String category = existing?.category ?? 'update';
    String sourceLang = existing?.sourceLang ?? 'tr';
    if (!kSupportedLanguageCodes.contains(sourceLang)) {
      sourceLang = 'tr';
    }
    bool isPublished = existing?.isPublished ?? true;
    bool isPinned = existing?.isPinned ?? false;
    bool sendPush = existing == null; // default ON for new items, OFF when editing
    bool isSaving = false;
    int translatedDone = 0;
    int translatedTotal = 59;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogCtx) => StatefulBuilder(
        builder: (ctx, setDialogState) {
          final l10n = AppLocalizations.of(ctx)!;
          final isDark = Theme.of(ctx).brightness == Brightness.dark;

          return AlertDialog(
            backgroundColor: isDark ? const Color(0xFF181924) : Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            title: Row(
              children: [
                const Icon(Icons.campaign_rounded, color: Color(0xFFE05A3A)),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    existing == null
                        ? l10n.updatesAndNews
                        : '${l10n.edit} • ${l10n.updatesAndNews}',
                    style: GoogleFonts.outfit(
                      fontWeight: FontWeight.w800,
                      fontSize: 18,
                    ),
                  ),
                ),
              ],
            ),
            content: SizedBox(
              width: 540,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Category & Source Language Row
                    Row(
                      children: [
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            initialValue: category,
                            decoration: InputDecoration(
                              labelText: l10n.category,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              isDense: true,
                            ),
                            items: [
                              DropdownMenuItem(
                                value: 'update',
                                child: Text(l10n.updatesCategoryUpdate),
                              ),
                              DropdownMenuItem(
                                value: 'feature',
                                child: Text(l10n.updatesCategoryFeature),
                              ),
                              DropdownMenuItem(
                                value: 'news',
                                child: Text(l10n.updatesCategoryNews),
                              ),
                              DropdownMenuItem(
                                value: 'maintenance',
                                child: Text(l10n.updatesCategoryMaintenance),
                              ),
                            ],
                            onChanged: isSaving
                                ? null
                                : (val) {
                                    if (val != null) {
                                      setDialogState(() => category = val);
                                    }
                                  },
                          ),
                        ),
                        const SizedBox(width: 10),
                        SizedBox(
                          width: 145,
                          child: DropdownButtonFormField<String>(
                            initialValue: sourceLang,
                            isExpanded: true,
                            decoration: InputDecoration(
                              labelText: l10n.languageLabel,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              isDense: true,
                            ),
                            items: kSupportedLanguageCodes
                                .map(
                                  (code) => DropdownMenuItem(
                                    value: code,
                                    child: Text(
                                      kLanguageNames[code] ??
                                          folioUpper(ctx, code),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                )
                                .toList(),
                            onChanged: isSaving
                                ? null
                                : (val) {
                                    if (val != null) {
                                      setDialogState(() => sourceLang = val);
                                    }
                                  },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    TextField(
                      controller: titleCtrl,
                      enabled: !isSaving,
                      decoration: InputDecoration(
                        labelText: l10n.webFieldTitle,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),

                    TextField(
                      controller: bodyCtrl,
                      enabled: !isSaving,
                      minLines: 4,
                      maxLines: 8,
                      decoration: InputDecoration(
                        labelText: l10n.description,
                        alignLabelWithHint: true,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),

                    TextField(
                      controller: versionCtrl,
                      enabled: !isSaving,
                      decoration: InputDecoration(
                        labelText: l10n.updatesVersionTagHint,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        isDense: true,
                      ),
                    ),
                    const SizedBox(height: 10),

                    TextField(
                      controller: imageCtrl,
                      enabled: !isSaving,
                      decoration: InputDecoration(
                        labelText: 'Cover Image URL (optional)',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        isDense: true,
                      ),
                    ),
                    const SizedBox(height: 10),

                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: actionUrlCtrl,
                            enabled: !isSaving,
                            decoration: InputDecoration(
                              labelText: 'Action URL (optional)',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              isDense: true,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextField(
                            controller: actionLabelCtrl,
                            enabled: !isSaving,
                            decoration: InputDecoration(
                              labelText: 'Button Text (optional)',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              isDense: true,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // Toggles
                    SwitchListTile.adaptive(
                      contentPadding: EdgeInsets.zero,
                      title: Text(
                        l10n.updatesPinToggle,
                        style: GoogleFonts.outfit(fontWeight: FontWeight.w600),
                      ),
                      value: isPinned,
                      onChanged: isSaving
                          ? null
                          : (v) => setDialogState(() => isPinned = v),
                    ),
                    SwitchListTile.adaptive(
                      contentPadding: EdgeInsets.zero,
                      title: Text(
                        l10n.webPublishedLabel,
                        style: GoogleFonts.outfit(fontWeight: FontWeight.w600),
                      ),
                      value: isPublished,
                      onChanged: isSaving
                          ? null
                          : (v) => setDialogState(() => isPublished = v),
                    ),
                    Container(
                      margin: const EdgeInsets.only(top: 4),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE05A3A).withValues(alpha: 0.09),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: const Color(0xFFE05A3A).withValues(alpha: 0.3),
                        ),
                      ),
                      child: SwitchListTile.adaptive(
                        contentPadding: EdgeInsets.zero,
                        activeTrackColor: const Color(0xFFE05A3A),
                        title: Text(
                          l10n.updatesSendPushToggleTitle,
                          style: GoogleFonts.outfit(
                            fontWeight: FontWeight.w700,
                            fontSize: 13.5,
                          ),
                        ),
                        subtitle: Text(
                          l10n.updatesSendPushToggleSubtitle,
                          style: GoogleFonts.outfit(fontSize: 11.5),
                        ),
                        value: sendPush,
                        onChanged: isSaving
                            ? null
                            : (v) => setDialogState(() => sendPush = v),
                      ),
                    ),

                    if (isSaving) ...[
                      const SizedBox(height: 14),
                      LinearProgressIndicator(
                        value: translatedTotal > 0
                            ? (translatedDone / translatedTotal).clamp(0.0, 1.0)
                            : null,
                        color: const Color(0xFFE05A3A),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '${l10n.updatesTranslatingProgress} ($translatedDone / $translatedTotal)',
                        style: GoogleFonts.outfit(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            actions: [
              TextButton(
                onPressed: isSaving ? null : () => Navigator.pop(dialogCtx),
                child: Text(l10n.cancel),
              ),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE05A3A),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: isSaving
                    ? const SizedBox(
                        width: 15,
                        height: 15,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(Icons.translate_rounded, size: 17),
                label: Text(l10n.updatesPublishButton),
                onPressed: isSaving
                    ? null
                    : () async {
                        final rawTitle = titleCtrl.text.trim();
                        final rawBody = bodyCtrl.text.trim();
                        if (rawTitle.isEmpty || rawBody.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(l10n.lutfenOnceBirDilde)),
                          );
                          return;
                        }
                        setDialogState(() {
                          isSaving = true;
                          translatedDone = 0;
                        });
                        try {
                          if (existing == null) {
                            final res = await _service.publishAnnouncement(
                              title: rawTitle,
                              body: rawBody,
                              sourceLang: sourceLang,
                              category: category,
                              versionTag: versionCtrl.text.trim(),
                              imageUrl: imageCtrl.text.trim(),
                              actionUrl: actionUrlCtrl.text.trim(),
                              actionLabel: actionLabelCtrl.text.trim(),
                              isPublished: isPublished,
                              isPinned: isPinned,
                              sendPush: sendPush,
                              onTranslateProgress: (done, total) {
                                if (dialogCtx.mounted) {
                                  setDialogState(() {
                                    translatedDone = done;
                                    translatedTotal = total;
                                  });
                                }
                              },
                            );
                            if (dialogCtx.mounted) Navigator.pop(dialogCtx);
                            await _loadPage(reset: true);
                            if (mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  backgroundColor: Colors.green,
                                  content: Text(
                                    res.pushDispatched
                                        ? '${l10n.success} • ${l10n.updatesPushSentLabel} (${res.pushTopics} lang)'
                                        : l10n.success,
                                  ),
                                ),
                              );
                            }
                          } else {
                            final res = await _service.updateAnnouncement(
                              id: existing.id,
                              title: rawTitle,
                              body: rawBody,
                              sourceLang: sourceLang,
                              category: category,
                              versionTag: versionCtrl.text.trim(),
                              imageUrl: imageCtrl.text.trim(),
                              actionUrl: actionUrlCtrl.text.trim(),
                              actionLabel: actionLabelCtrl.text.trim(),
                              isPublished: isPublished,
                              isPinned: isPinned,
                              sendPush: sendPush,
                              retranslateAll: rawTitle != existing.title ||
                                  rawBody != existing.body ||
                                  existing.titles.length < 50,
                              existingTitles: existing.titles,
                              existingBodies: existing.bodies,
                              existingActionLabels: existing.actionLabels,
                              onTranslateProgress: (done, total) {
                                if (dialogCtx.mounted) {
                                  setDialogState(() {
                                    translatedDone = done;
                                    translatedTotal = total;
                                  });
                                }
                              },
                            );
                            if (dialogCtx.mounted) Navigator.pop(dialogCtx);
                            await _loadPage(reset: true);
                            if (mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  backgroundColor: Colors.green,
                                  content: Text(
                                    res.pushDispatched
                                        ? '${l10n.success} • ${l10n.updatesPushSentLabel}'
                                        : l10n.success,
                                  ),
                                ),
                              );
                            }
                          }
                        } catch (e) {
                          setDialogState(() => isSaving = false);
                          if (mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                backgroundColor: Colors.red,
                                content: Text(l10n.error(e.toString())),
                              ),
                            );
                          }
                        }
                      },
              ),
            ],
          );
        },
      ),
    ).whenComplete(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        titleCtrl.dispose();
        bodyCtrl.dispose();
        versionCtrl.dispose();
        imageCtrl.dispose();
        actionUrlCtrl.dispose();
        actionLabelCtrl.dispose();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (_loading) {
      return const SearchResultSkeleton();
    }
    final items = _items;

    return RefreshIndicator(
      onRefresh: () => _loadPage(reset: true),
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: isDark
                        ? [const Color(0xFF231817), const Color(0xFF14151D)]
                        : [const Color(0xFFFFF3EE), Colors.white],
                  ),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: const Color(0xFFE05A3A).withValues(alpha: 0.3),
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE05A3A).withValues(alpha: 0.15),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.newspaper_rounded,
                        color: Color(0xFFE05A3A),
                        size: 26,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.updatesAndNews,
                            style: GoogleFonts.outfit(
                              fontSize: 17,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            l10n.updatesAndNewsSubtitle,
                            style: GoogleFonts.outfit(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFE05A3A),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () => _openEditorDialog(),
                      icon: const Icon(Icons.add_rounded, size: 18),
                      label: Text(l10n.add),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              if (items.isEmpty)
                Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 40),
                    child: Text(
                      l10n.updatesEmptyTitle,
                      style: GoogleFonts.outfit(color: Colors.grey),
                    ),
                  ),
                )
              else
                ...items.map((item) {
                  final dateStr =
                      DateFormat('dd MMM yyyy, HH:mm').format(item.createdAt);
                  final langCount = item.titles.length;
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: isDark ? const Color(0xFF171822) : Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: item.isPublished
                            ? Colors.grey.withValues(alpha: 0.2)
                            : Colors.orange.withValues(alpha: 0.4),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFE05A3A)
                                    .withValues(alpha: 0.14),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                folioUpper(context, item.category),
                                style: GoogleFonts.outfit(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w800,
                                  color: const Color(0xFFE05A3A),
                                ),
                              ),
                            ),
                            if (item.versionTag != null) ...[
                              const SizedBox(width: 6),
                              Text(
                                item.versionTag!,
                                style: GoogleFonts.outfit(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.teal,
                                ),
                              ),
                            ],
                            const SizedBox(width: 8),
                            Text(
                              '$langCount/60 lang',
                              style: GoogleFonts.outfit(
                                fontSize: 11,
                                color: Colors.blueAccent,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            if (item.pushSentAt != null) ...[
                              const SizedBox(width: 8),
                              const Icon(
                                Icons.notifications_active_rounded,
                                size: 13,
                                color: Colors.green,
                              ),
                              const SizedBox(width: 3),
                              Text(
                                l10n.updatesPushSentLabel,
                                style: GoogleFonts.outfit(
                                  fontSize: 10.5,
                                  color: Colors.green,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                            const Spacer(),
                            Text(
                              dateStr,
                              style: GoogleFonts.outfit(
                                fontSize: 11,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          item.title,
                          style: GoogleFonts.outfit(
                            fontSize: 15.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item.body,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.outfit(
                            fontSize: 12.5,
                            color: Colors.grey,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: [
                            OutlinedButton.icon(
                              onPressed: () =>
                                  _openEditorDialog(existing: item),
                              icon: const Icon(Icons.edit_rounded, size: 15),
                              label: Text(l10n.edit),
                            ),
                            OutlinedButton.icon(
                              onPressed: () async {
                                await _service.togglePinned(
                                  item.id,
                                  !item.isPinned,
                                );
                                await _loadPage(reset: true);
                              },
                              icon: Icon(
                                item.isPinned
                                    ? Icons.push_pin_rounded
                                    : Icons.push_pin_outlined,
                                size: 15,
                              ),
                              label: Text(l10n.updatesPinToggle),
                            ),
                            OutlinedButton.icon(
                              onPressed: () async {
                                final res =
                                    await _service.sendPushBroadcast(item.id);
                                await _loadPage(reset: true);
                                if (context.mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      backgroundColor: res.success
                                          ? Colors.green
                                          : Colors.red,
                                      content: Text(
                                        res.success
                                            ? '${l10n.updatesPushSentLabel} (${res.sentTopics} lang)'
                                            : l10n.error('Push failed'),
                                      ),
                                    ),
                                  );
                                }
                              },
                              icon: const Icon(
                                Icons.notifications_active_outlined,
                                size: 15,
                              ),
                              label: const Text('Push'),
                            ),
                            IconButton(
                              tooltip: l10n.delete,
                              icon: const Icon(
                                Icons.delete_outline_rounded,
                                color: Colors.redAccent,
                              ),
                              onPressed: () async {
                                await _service.deleteAnnouncement(item.id);
                                await _loadPage(reset: true);
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                }),
              if (_hasMore)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Center(
                    child: OutlinedButton.icon(
                      onPressed: _loadingMore ? null : () => _loadPage(),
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
          ),
        ),
    );
  }
}
