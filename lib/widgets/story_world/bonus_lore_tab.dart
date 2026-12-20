import 'dart:ui' show ImageFilter;
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

import '../../screens/coin_store_screen.dart';
import '../../screens/public_profile_screen.dart';
import '../../services/story_world_service.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_bento.dart';
import '../mobile/folio_buttons.dart';

class BonusLoreTab extends StatefulWidget {
  final String storyId;
  final bool isAuthor;
  final String? authorId;
  final String searchQuery;
  final int readerChapterProgress;

  const BonusLoreTab({
    super.key,
    required this.storyId,
    required this.isAuthor,
    this.authorId,
    this.searchQuery = '',
    this.readerChapterProgress = 0,
  });

  @override
  State<BonusLoreTab> createState() => _BonusLoreTabState();
}

class _BonusLoreTabState extends State<BonusLoreTab> {
  static const int _lorePassPrice = 10;

  final _service = StoryWorldService();
  final Set<String> _revealedSpoilers = {};
  bool _checkingAccess = true;
  bool _hasAccess = false;
  bool _unlocking = false;
  String? _resolvedAuthorId;

  @override
  void initState() {
    super.initState();
    _resolvedAuthorId = widget.authorId;
    _checkAccess();
  }

  @override
  void didUpdateWidget(covariant BonusLoreTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.storyId != widget.storyId ||
        oldWidget.isAuthor != widget.isAuthor ||
        oldWidget.authorId != widget.authorId) {
      _resolvedAuthorId = widget.authorId;
      _checkAccess();
    }
  }

  Future<void> _checkAccess() async {
    if (widget.isAuthor) {
      if (mounted) {
        setState(() {
          _hasAccess = true;
          _checkingAccess = false;
        });
      }
      return;
    }

    if (mounted) setState(() => _checkingAccess = true);
    final uid = FirebaseAuth.instance.currentUser?.uid ?? '';
    String? authorId = _resolvedAuthorId;
    if ((authorId == null || authorId.isEmpty) && uid.isNotEmpty) {
      try {
        final sDoc = await FirebaseFirestore.instance
            .collection('stories')
            .doc(widget.storyId)
            .get();
        authorId = sDoc.data()?['authorId']?.toString();
      } catch (_) {}
    }

    final allowed = await _service.hasBonusLoreAccess(
      storyId: widget.storyId,
      uid: uid,
      authorId: authorId,
    );
    if (mounted) {
      setState(() {
        _resolvedAuthorId = authorId;
        _hasAccess = allowed;
        _checkingAccess = false;
      });
    }
  }

  Future<void> _handleUnlockLorePass() async {
    if (_unlocking) return;
    final l10n = AppLocalizations.of(context)!;
    final isTr = Localizations.localeOf(context).languageCode == 'tr';
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.pleaseLogin)),
      );
      return;
    }

    setState(() => _unlocking = true);
    try {
      final result = await _service.unlockLorePass(
        widget.storyId,
        price: _lorePassPrice,
      );
      if (!mounted) return;
      if (result['success'] == true) {
        setState(() {
          _hasAccess = true;
          _unlocking = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              isTr
                  ? 'Lore Pass açıldı! Özel evren notlarına artık erişebilirsin.'
                  : 'Lore Pass unlocked! You now have access to exclusive lore.',
            ),
            backgroundColor: const Color(0xFF0F766E),
          ),
        );
      } else if (result['error'] == 'INSUFFICIENT_FUNDS') {
        setState(() => _unlocking = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.insufficientCoins),
            backgroundColor: Colors.orange.shade700,
            action: SnackBarAction(
              label: isTr ? 'Jeton Al' : 'Get Coins',
              textColor: Colors.white,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const CoinStoreScreen()),
                );
              },
            ),
          ),
        );
      } else {
        setState(() => _unlocking = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              (result['error'] ??
                      (isTr ? 'İşlem tamamlanamadı.' : 'Unlock failed.'))
                  .toString(),
            ),
            backgroundColor: Colors.redAccent,
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;
      setState(() => _unlocking = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString().replaceAll(RegExp(r'^\[.*?\]\s*'), '')),
          backgroundColor: Colors.redAccent,
        ),
      );
    }
  }

  static const List<String> _categories = [
    'behind_the_scenes',
    'deleted_scene',
    'secret_lore',
    'author_note',
  ];

  String _categoryLabel(String key, bool isTr) {
    switch (key) {
      case 'deleted_scene':
        return isTr ? 'Silinen Sahne' : 'Deleted Scene';
      case 'secret_lore':
        return isTr ? 'Gizli Lore' : 'Secret Lore';
      case 'author_note':
        return isTr ? 'Yazar Notu' : 'Author Note';
      default:
        return isTr ? 'Sahne Arkası' : 'Behind the Scenes';
    }
  }

  IconData _categoryIcon(String key) {
    switch (key) {
      case 'deleted_scene':
        return Icons.movie_filter_rounded;
      case 'secret_lore':
        return Icons.auto_awesome_rounded;
      case 'author_note':
        return Icons.edit_note_rounded;
      default:
        return Icons.workspace_premium_rounded;
    }
  }

  Color _categoryColor(String key) {
    switch (key) {
      case 'deleted_scene':
        return const Color(0xFFDB2777);
      case 'secret_lore':
        return const Color(0xFF7C3AED);
      case 'author_note':
        return const Color(0xFF0F766E);
      default:
        return const Color(0xFFD97706);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.folio;
    final isTr = Localizations.localeOf(context).languageCode == 'tr';

    if (_checkingAccess) {
      return Center(child: CircularProgressIndicator(color: t.signalCoral));
    }

    if (!_hasAccess && !widget.isAuthor) {
      return _buildLockedCard(context, isTr);
    }

    return StreamBuilder<QuerySnapshot>(
      stream: _service.getBonusLore(widget.storyId),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          // Server rules denied access (e.g. expired subscription) -> show clean lock card
          if (!widget.isAuthor) {
            return _buildLockedCard(context, isTr);
          }
          return Center(
            child: Text(
              isTr ? 'Özel lore yüklenemedi.' : 'Could not load bonus lore.',
              style: FolioTypography.body(color: t.inkMuted),
            ),
          );
        }

        if (snapshot.connectionState == ConnectionState.waiting &&
            !snapshot.hasData) {
          return Center(child: CircularProgressIndicator(color: t.signalCoral));
        }

        var docs = snapshot.data?.docs ?? [];
        final q = widget.searchQuery.trim().toLowerCase();
        if (q.isNotEmpty) {
          docs = docs.where((d) {
            final m = d.data() as Map<String, dynamic>? ?? {};
            final title = (m['title'] ?? '').toString().toLowerCase();
            final content = (m['content'] ?? '').toString().toLowerCase();
            return title.contains(q) || content.contains(q);
          }).toList();
        }

        return Stack(
          children: [
            if (docs.isEmpty)
              _buildEmptyState(context, isTr)
            else
              ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 92),
                itemCount: docs.length,
                itemBuilder: (context, index) {
                  final doc = docs[index];
                  final data = doc.data() as Map<String, dynamic>? ?? {};
                  return _buildLoreCard(context, doc, data, isTr);
                },
              ),
            if (widget.isAuthor)
              Positioned(
                right: 16,
                bottom: 16,
                child: GestureDetector(
                  onTap: () => _showLoreEditorSheet(context),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFD97706), Color(0xFFE84A27)],
                      ),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFE84A27).withValues(alpha: 0.3),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.add_rounded,
                            color: Colors.white, size: 20),
                        const SizedBox(width: 6),
                        Text(
                          isTr ? 'Özel Lore Ekle' : 'Add Bonus Lore',
                          style: GoogleFonts.outfit(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  Widget _buildLockedCard(BuildContext context, bool isTr) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 36),
      child: Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF10131C), Color(0xFF1B1624)],
          ),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: const Color(0xFFD97706).withValues(alpha: 0.45),
            width: 1.2,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFFD97706).withValues(alpha: 0.16),
                border: Border.all(
                  color: const Color(0xFFD97706).withValues(alpha: 0.5),
                ),
              ),
              child: const Icon(
                Icons.workspace_premium_rounded,
                size: 32,
                color: Color(0xFFF59E0B),
              ),
            ),
            const SizedBox(height: 14),
            FolioMonoBadge(
              label: isTr
                  ? 'ABONE · CODEX PRO · LORE PASS'
                  : 'SUBSCRIBER · CODEX PRO · LORE PASS',
              backgroundColor: const Color(0xFFD97706).withValues(alpha: 0.18),
              textColor: const Color(0xFFFBBF24),
              borderColor: const Color(0xFFD97706).withValues(alpha: 0.4),
              fontSize: 10,
            ),
            const SizedBox(height: 12),
            Text(
              isTr ? 'Özel Evren Notları Kilitli' : 'Exclusive Bonus Lore',
              textAlign: TextAlign.center,
              style: FolioTypography.display(
                fontSize: 21,
                color: const Color(0xFFFAF7F2),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              isTr
                  ? 'Sahne arkası notlar, silinen sahneler ve gizli evren sırları yalnızca yazar aboneleri, Codex PRO üyeleri ve Lore Pass sahipleri için açıktır.'
                  : 'Behind-the-scenes author notes, deleted scenes, and secret worldbuilding lore are exclusive to writer subscribers, Codex PRO members, and Lore Pass holders.',
              textAlign: TextAlign.center,
              style: FolioTypography.body(
                fontSize: 13.5,
                height: 1.55,
                color: const Color(0xFFFAF7F2).withValues(alpha: 0.78),
              ),
            ),
            const SizedBox(height: 20),
            FolioTactileButton(
              label: _unlocking
                  ? (isTr ? 'Açılıyor...' : 'Unlocking...')
                  : (isTr
                      ? 'Lore Pass Aç ($_lorePassPrice Jeton)'
                      : 'Unlock Lore Pass ($_lorePassPrice Coins)'),
              leadingIcon: Icons.lock_open_rounded,
              variant: FolioButtonVariant.primaryCoral,
              expanded: true,
              height: 48,
              onPressed: _unlocking ? null : _handleUnlockLorePass,
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              const CoinStoreScreen(initialFocusPremium: true),
                        ),
                      ).then((_) => _checkAccess());
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFFFBBF24),
                      side: BorderSide(
                        color: const Color(0xFFFBBF24).withValues(alpha: 0.45),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    icon: const Icon(Icons.auto_awesome_rounded, size: 16),
                    label: Text(
                      'Codex PRO',
                      style: FolioTypography.body(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFFFBBF24),
                      ),
                    ),
                  ),
                ),
                if (_resolvedAuthorId != null &&
                    _resolvedAuthorId!.isNotEmpty) ...[
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => PublicProfileScreen(
                              userId: _resolvedAuthorId!,
                            ),
                          ),
                        ).then((_) => _checkAccess());
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFFFAF7F2),
                        side: BorderSide(
                          color: Colors.white.withValues(alpha: 0.25),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      icon: const Icon(Icons.star_rounded, size: 16),
                      label: Text(
                        l10n.subscribe,
                        overflow: TextOverflow.ellipsis,
                        style: FolioTypography.body(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFFFAF7F2),
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 8),
            TextButton.icon(
              onPressed: _checkAccess,
              icon: Icon(Icons.refresh_rounded, size: 15, color: t.inkMuted),
              label: Text(
                isTr ? 'Erişimi Yenile' : 'Refresh Access',
                style: FolioTypography.mono(
                  fontSize: 11,
                  color: const Color(0xFFFAF7F2).withValues(alpha: 0.65),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context, bool isTr) {
    final t = context.folio;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.workspace_premium_outlined,
              size: 56,
              color: t.inkMuted.withValues(alpha: 0.45),
            ),
            const SizedBox(height: 12),
            Text(
              widget.isAuthor
                  ? (isTr
                      ? 'Henüz özel lore notu eklenmedi. Aboneler ve Lore Pass sahipleri için sahne arkası içerik paylaş!'
                      : 'No bonus lore yet. Publish behind-the-scenes notes for subscribers & Lore Pass holders!')
                  : (isTr
                      ? 'Yazar henüz özel lore notu paylaşmadı.'
                      : 'The author has not published bonus lore yet.'),
              textAlign: TextAlign.center,
              style: FolioTypography.body(fontSize: 13.5, color: t.inkMuted),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoreCard(
    BuildContext context,
    DocumentSnapshot doc,
    Map<String, dynamic> data,
    bool isTr,
  ) {
    final t = context.folio;
    final l10n = AppLocalizations.of(context)!;
    final title = (data['title'] ?? '').toString();
    final content = (data['content'] ?? '').toString();
    final category = (data['category'] ?? 'behind_the_scenes').toString();
    final unlocksAt = (data['unlocksAtChapterIndex'] as num?)?.toInt() ?? 0;
    final color = _categoryColor(category);
    final isSpoilerLocked = !widget.isAuthor &&
        unlocksAt > 0 &&
        unlocksAt > widget.readerChapterProgress &&
        !_revealedSpoilers.contains(doc.id);

    final cardInner = FolioBentoCard(
      padding: const EdgeInsets.all(16),
      borderRadius: FolioMetrics.outerRadius,
      borderColor: color.withValues(alpha: 0.35),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(_categoryIcon(category), color: color, size: 18),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        FolioMonoBadge(
                          label: _categoryLabel(category, isTr).toUpperCase(),
                          backgroundColor: color.withValues(alpha: 0.12),
                          textColor: color,
                          borderColor: color.withValues(alpha: 0.3),
                          fontSize: 9.5,
                        ),
                        if (unlocksAt > 0) ...[
                          const SizedBox(width: 6),
                          FolioMonoBadge(
                            label: isTr ? 'Bölüm $unlocksAt+' : 'Ch. $unlocksAt+',
                            backgroundColor:
                                t.statusWarning.withValues(alpha: 0.14),
                            textColor: t.statusWarning,
                            borderColor:
                                t.statusWarning.withValues(alpha: 0.35),
                            fontSize: 9.5,
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      title,
                      style: FolioTypography.display(
                        fontSize: 16,
                        color: t.inkPrimary,
                      ),
                    ),
                  ],
                ),
              ),
              if (widget.isAuthor)
                PopupMenuButton<String>(
                  padding: EdgeInsets.zero,
                  icon: Icon(Icons.more_vert_rounded,
                      size: 20, color: t.inkMuted),
                  onSelected: (val) {
                    if (val == 'edit') {
                      _showLoreEditorSheet(context, doc: doc);
                    } else if (val == 'delete') {
                      _service.deleteBonusLore(widget.storyId, doc.id);
                    }
                  },
                  itemBuilder: (_) => [
                    PopupMenuItem(
                      value: 'edit',
                      child: Row(
                        children: [
                          const Icon(Icons.edit_rounded, size: 18),
                          const SizedBox(width: 8),
                          Text(l10n.edit),
                        ],
                      ),
                    ),
                    PopupMenuItem(
                      value: 'delete',
                      child: Row(
                        children: [
                          const Icon(Icons.delete_rounded,
                              size: 18, color: Colors.red),
                          const SizedBox(width: 8),
                          Text(l10n.delete,
                              style: const TextStyle(color: Colors.red)),
                        ],
                      ),
                    ),
                  ],
                ),
            ],
          ),
          if (content.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(
              content,
              style: FolioTypography.body(
                fontSize: 13.5,
                height: 1.6,
                color: t.inkSecondary,
              ),
            ),
          ],
        ],
      ),
    );

    if (!isSpoilerLocked) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: cardInner,
      );
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GestureDetector(
        onTap: () => setState(() => _revealedSpoilers.add(doc.id)),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
          child: Stack(
            children: [
              ImageFiltered(
                imageFilter: ImageFilter.blur(sigmaX: 9, sigmaY: 9),
                child: IgnorePointer(child: cardInner),
              ),
              Positioned.fill(
                child: Container(
                  color: Colors.black.withValues(alpha: 0.52),
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.visibility_off_rounded,
                          color: Color(0xFFFBBF24), size: 28),
                      const SizedBox(height: 6),
                      Text(
                        isTr
                            ? 'Spoiler (Bölüm $unlocksAt)'
                            : 'Spoiler (Ch. $unlocksAt)',
                        style: FolioTypography.display(
                          fontSize: 14,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        isTr ? 'Görmek için dokun' : 'Tap to reveal',
                        style: FolioTypography.mono(
                          fontSize: 11,
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showLoreEditorSheet(BuildContext context, {DocumentSnapshot? doc}) {
    final l10n = AppLocalizations.of(context)!;
    final isTr = Localizations.localeOf(context).languageCode == 'tr';
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final existing = doc?.data() as Map<String, dynamic>?;
    final titleCtrl = TextEditingController(text: existing?['title'] ?? '');
    final contentCtrl = TextEditingController(text: existing?['content'] ?? '');
    final existingUnlock =
        (existing?['unlocksAtChapterIndex'] as num?)?.toInt();
    final unlockCtrl = TextEditingController(
      text: (existingUnlock != null && existingUnlock > 0)
          ? existingUnlock.toString()
          : '',
    );
    String category = (existing?['category'] ?? 'behind_the_scenes').toString();
    if (!_categories.contains(category)) category = 'behind_the_scenes';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) => Container(
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF1A1A2E) : Colors.white,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
          ),
          padding: EdgeInsets.fromLTRB(
            20,
            20,
            20,
            MediaQuery.of(ctx).viewInsets.bottom +
                MediaQuery.of(ctx).padding.bottom +
                20,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  doc == null
                      ? (isTr ? 'Yeni Özel Lore' : 'New Bonus Lore')
                      : (isTr ? 'Özel Lore Düzenle' : 'Edit Bonus Lore'),
                  style: GoogleFonts.merriweather(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: titleCtrl,
                  style: GoogleFonts.outfit(
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                  decoration: InputDecoration(
                    labelText: isTr ? 'Başlık' : 'Title',
                    filled: true,
                    fillColor: isDark
                        ? Colors.white.withValues(alpha: 0.05)
                        : Colors.black.withValues(alpha: 0.03),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: _categories.map((cat) {
                    final selected = category == cat;
                    final col = _categoryColor(cat);
                    return ChoiceChip(
                      label: Text(_categoryLabel(cat, isTr)),
                      selected: selected,
                      selectedColor: col,
                      labelStyle: GoogleFonts.outfit(
                        fontSize: 12,
                        color: selected
                            ? Colors.white
                            : (isDark ? Colors.white70 : Colors.black87),
                      ),
                      onSelected: (v) {
                        if (v) setSheetState(() => category = cat);
                      },
                    );
                  }).toList(),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: contentCtrl,
                  maxLines: 5,
                  style: GoogleFonts.outfit(
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                  decoration: InputDecoration(
                    labelText: isTr ? 'Özel İçerik' : 'Exclusive Content',
                    filled: true,
                    fillColor: isDark
                        ? Colors.white.withValues(alpha: 0.05)
                        : Colors.black.withValues(alpha: 0.03),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: unlockCtrl,
                  keyboardType: TextInputType.number,
                  style: GoogleFonts.outfit(
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                  decoration: InputDecoration(
                    labelText: isTr
                        ? 'Spoiler Kalkanı: Açılacağı Bölüm # (Opsiyonel)'
                        : 'Spoiler Shield: Unlocks at Chapter # (Optional)',
                    filled: true,
                    fillColor: isDark
                        ? Colors.white.withValues(alpha: 0.05)
                        : Colors.black.withValues(alpha: 0.03),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () async {
                      if (titleCtrl.text.trim().isEmpty) return;
                      final parsedCh = int.tryParse(unlockCtrl.text.trim());
                      final payload = <String, dynamic>{
                        'title': titleCtrl.text.trim(),
                        'category': category,
                        'content': contentCtrl.text.trim(),
                      };
                      if (parsedCh != null && parsedCh > 0) {
                        payload['unlocksAtChapterIndex'] = parsedCh;
                      } else if (doc != null) {
                        payload['unlocksAtChapterIndex'] = FieldValue.delete();
                      }
                      await _service.saveBonusLore(
                        widget.storyId,
                        doc?.id,
                        payload,
                      );
                      if (ctx.mounted) Navigator.pop(ctx);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFE84A27),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: Text(
                      l10n.save,
                      style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ).whenComplete(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        titleCtrl.dispose();
        contentCtrl.dispose();
        unlockCtrl.dispose();
      });
    });
  }
}
