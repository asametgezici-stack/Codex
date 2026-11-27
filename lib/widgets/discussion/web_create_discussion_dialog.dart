import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

import '../../services/discussion_service.dart';
import '../../utils/author_resolver.dart';
import '../author_avatar.dart';
import '../user_badge_widget.dart';

class WebCreateDiscussionDialog extends StatefulWidget {
  final String? initialCategory;
  final String? initialAttachedStoryId;
  final String? initialAttachedStoryTitle;
  final String? initialAttachedStoryCover;

  const WebCreateDiscussionDialog({
    super.key,
    this.initialCategory,
    this.initialAttachedStoryId,
    this.initialAttachedStoryTitle,
    this.initialAttachedStoryCover,
  });

  static Future<bool?> show(
    BuildContext context, {
    String? initialCategory,
    String? initialAttachedStoryId,
    String? initialAttachedStoryTitle,
    String? initialAttachedStoryCover,
  }) {
    return showDialog<bool>(
      context: context,
      barrierDismissible: true,
      barrierColor: Colors.black.withValues(alpha: 0.65),
      builder: (ctx) => WebCreateDiscussionDialog(
        initialCategory: initialCategory,
        initialAttachedStoryId: initialAttachedStoryId,
        initialAttachedStoryTitle: initialAttachedStoryTitle,
        initialAttachedStoryCover: initialAttachedStoryCover,
      ),
    );
  }

  @override
  State<WebCreateDiscussionDialog> createState() => _WebCreateDiscussionDialogState();
}

class _WebCreateDiscussionDialogState extends State<WebCreateDiscussionDialog> {
  final DiscussionService _service = DiscussionService();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();
  final TextEditingController _tagController = TextEditingController();
  final FocusNode _contentFocusNode = FocusNode();

  String _selectedCategory = 'Genel';
  final List<String> _tags = [];
  bool _isSubmitting = false;

  // Attached Story
  String? _attachedStoryId;
  String? _attachedStoryTitle;
  String? _attachedStoryCover;

  // Image Upload
  Uint8List? _selectedImageBytes;

  // Search Stories Modal State
  bool _isSearchingStories = false;
  final TextEditingController _storySearchController = TextEditingController();
  List<Map<String, dynamic>> _searchResults = [];

  final List<Map<String, dynamic>> _categories = [
    {'name': 'Genel', 'icon': Icons.public_rounded},
    {'name': 'Kitap Kulübü', 'icon': Icons.menu_book_rounded},
    {'name': 'Yazarlık Tavsiyeleri', 'icon': Icons.edit_note_rounded},
    {'name': 'Karakter Analizi', 'icon': Icons.psychology_rounded},
    {'name': 'Teori & İnceleme', 'icon': Icons.lightbulb_outline_rounded},
    {'name': 'Evren Tasarımı', 'icon': Icons.auto_awesome_rounded},
    {'name': 'Sesli Hikayeler', 'icon': Icons.headphones_rounded},
  ];

  @override
  void initState() {
    super.initState();
    if (widget.initialCategory != null && widget.initialCategory!.isNotEmpty) {
      _selectedCategory = widget.initialCategory!;
    }
    _attachedStoryId = widget.initialAttachedStoryId;
    _attachedStoryTitle = widget.initialAttachedStoryTitle;
    _attachedStoryCover = widget.initialAttachedStoryCover;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    _tagController.dispose();
    _storySearchController.dispose();
    _contentFocusNode.dispose();
    super.dispose();
  }

  void _insertMarkdown(String prefix, String suffix) {
    final text = _contentController.text;
    final selection = _contentController.selection;
    if (!selection.isValid) {
      _contentController.text = '$text$prefix$suffix';
      return;
    }
    final selectedText = text.substring(selection.start, selection.end);
    final newText = text.replaceRange(selection.start, selection.end, '$prefix$selectedText$suffix');
    _contentController.text = newText;
    _contentController.selection = TextSelection(
      baseOffset: selection.start + prefix.length,
      extentOffset: selection.start + prefix.length + selectedText.length,
    );
    _contentFocusNode.requestFocus();
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final file = await picker.pickImage(source: ImageSource.gallery, maxWidth: 1920, maxHeight: 1080, imageQuality: 85);
    if (file != null) {
      final bytes = await file.readAsBytes();
      setState(() {
        _selectedImageBytes = bytes;
      });
    }
  }

  Future<void> _searchStories(String query) async {
    if (query.trim().isEmpty) {
      setState(() => _searchResults = []);
      return;
    }
    setState(() => _isSearchingStories = true);
    try {
      final snap = await FirebaseFirestore.instance
          .collection('stories')
          .where('isPublished', isEqualTo: true)
          .limit(10)
          .get();

      final q = query.toLowerCase();
      final results = snap.docs
          .map((d) => {'id': d.id, ...d.data()})
          .where((s) => (s['title'] ?? '').toString().toLowerCase().contains(q))
          .toList();

      if (mounted) setState(() => _searchResults = results);
    } catch (_) {
    } finally {
      if (mounted) setState(() => _isSearchingStories = false);
    }
  }

  Future<void> _submitPost() async {
    final l10n = AppLocalizations.of(context)!;
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.girisYapmalisiniz)));
      return;
    }

    final title = _titleController.text.trim();
    final content = _contentController.text.trim();

    if (title.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.lutfenBirBaslikGirin)));
      return;
    }
    if (content.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.lutfenBirIcerikGirin)));
      return;
    }

    setState(() => _isSubmitting = true);

    String? imageUrl;
    if (_selectedImageBytes != null) {
      try {
        final ref = FirebaseStorage.instance
            .ref()
            .child('discussion_images')
            .child('${DateTime.now().millisecondsSinceEpoch}_${user.uid}.jpg');
        final uploadTask = await ref.putData(_selectedImageBytes!, SettableMetadata(contentType: 'image/jpeg'));
        imageUrl = await uploadTask.ref.getDownloadURL();
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${l10n.birHataOlustu}: $e')));
        }
      }
    }

    try {
      await _service.createPost(
        content,
        title: title,
        category: _selectedCategory,
        tags: _tags,
        imageUrl: imageUrl,
        attachedStoryId: _attachedStoryId,
        attachedStoryTitle: _attachedStoryTitle,
        attachedStoryCover: _attachedStoryCover,
      );

      if (mounted) {
        Navigator.of(context).pop(true);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.tartismaBasariylaOlusturuldu),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${l10n.birHataOlustu}: $e'),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  void _addTag(String val) {
    final cleaned = val.replaceAll('#', '').trim();
    if (cleaned.isNotEmpty && !_tags.contains(cleaned) && _tags.length < 5) {
      setState(() {
        _tags.add(cleaned);
        _tagController.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final user = FirebaseAuth.instance.currentUser;
    final bg = isDark ? const Color(0xFF181724) : Colors.white;
    final borderColor = isDark ? Colors.white.withValues(alpha: 0.1) : Colors.black.withValues(alpha: 0.1);

    return CallbackShortcuts(
      bindings: <ShortcutActivator, VoidCallback>{
        const SingleActivator(LogicalKeyboardKey.enter, control: true): _submitPost,
        const SingleActivator(LogicalKeyboardKey.enter, meta: true): _submitPost,
        const SingleActivator(LogicalKeyboardKey.escape): () => Navigator.of(context).pop(),
      },
      child: Focus(
        autofocus: true,
        child: Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Container(
            width: 760,
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(context).size.height * 0.9,
            ),
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: borderColor, width: 1.2),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.35),
                  blurRadius: 36,
                  offset: const Offset(0, 16),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // ─── DIALOG HEADER ───
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
                  decoration: BoxDecoration(
                    border: Border(bottom: BorderSide(color: borderColor)),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFFFF8A00), Color(0xFFFF5E00)],
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.forum_rounded, color: Colors.white, size: 20),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.yeniBirTartismaBaslat,
                              style: GoogleFonts.outfit(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: isDark ? Colors.white : Colors.black87,
                              ),
                            ),
                            Text(
                              l10n.tartismaBaslatAciklama,
                              style: TextStyle(
                                fontSize: 13,
                                color: isDark ? Colors.grey[400] : Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close_rounded),
                        tooltip: l10n.iptal,
                        onPressed: () => Navigator.of(context).pop(),
                        splashRadius: 20,
                      ),
                    ],
                  ),
                ),

                // ─── SCROLLABLE CONTENT BODY ───
                Flexible(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // User Identity Strip
                        if (user != null)
                          FutureBuilder<Map<String, dynamic>>(
                            future: AuthorResolver.resolveAuthor(
                              authorId: user.uid,
                              fallbackName: user.displayName ?? user.email?.split('@').first ?? 'Okur',
                            ),
                            builder: (context, snap) {
                              final l10n = AppLocalizations.of(context)!;
                              final authorName = snap.data?['name'] ?? user.displayName ?? 'Okur';
                              final authorHandle = snap.data?['username'] ?? user.email?.split('@').first ?? 'okur';
                              final photoUrl = snap.data?['image'] ?? user.photoURL ?? '';

                              return Container(
                                margin: const EdgeInsets.only(bottom: 18),
                                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                                decoration: BoxDecoration(
                                  color: isDark ? Colors.white.withValues(alpha: 0.04) : Colors.grey.withValues(alpha: 0.06),
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(color: borderColor),
                                ),
                                child: Row(
                                  children: [
                                    AuthorAvatar(
                                      imageUrl: photoUrl,
                                      name: authorName,
                                      radius: 19,
                                      showName: false,
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Text(
                                                authorName,
                                                style: GoogleFonts.outfit(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 14,
                                                  color: isDark ? Colors.white : Colors.black87,
                                                ),
                                              ),
                                              const SizedBox(width: 6),
                                              UserBadgeWidget(userData: snap.data ?? {}),
                                            ],
                                          ),
                                          Text(
                                            '@$authorHandle',
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: isDark ? Colors.grey[400] : Colors.grey[600],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: Colors.orange.withValues(alpha: 0.15),
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Text(
                                        _selectedCategory,
                                        style: GoogleFonts.outfit(
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.orange,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),

                        // ─── CATEGORY SELECTOR CHIPS ───
                        Text(
                          l10n.kategoriSecin,
                          style: GoogleFonts.outfit(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: isDark ? Colors.grey[300] : Colors.grey[800],
                          ),
                        ),
                        const SizedBox(height: 8),
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: _categories.map((cat) {
                              final isSelected = _selectedCategory == cat['name'];
                              return Padding(
                                padding: const EdgeInsets.only(right: 8),
                                child: FilterChip(
                                  avatar: Icon(
                                    cat['icon'] as IconData,
                                    size: 16,
                                    color: isSelected ? Colors.white : (isDark ? Colors.grey[400] : Colors.grey[700]),
                                  ),
                                  label: Text(cat['name'] as String),
                                  selected: isSelected,
                                  onSelected: (val) {
                                    if (val) setState(() => _selectedCategory = cat['name'] as String);
                                  },
                                  selectedColor: Colors.orange,
                                  backgroundColor: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.grey.withValues(alpha: 0.08),
                                  labelStyle: GoogleFonts.outfit(
                                    fontSize: 12,
                                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                    color: isSelected ? Colors.white : (isDark ? Colors.white70 : Colors.black87),
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                    side: BorderSide(
                                      color: isSelected ? Colors.orange : borderColor,
                                    ),
                                  ),
                                  showCheckmark: false,
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                        const SizedBox(height: 18),

                        // ─── TITLE INPUT ───
                        Text(
                          l10n.tartismaBasligi,
                          style: GoogleFonts.outfit(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: isDark ? Colors.grey[300] : Colors.grey[800],
                          ),
                        ),
                        const SizedBox(height: 6),
                        TextField(
                          controller: _titleController,
                          maxLength: 120,
                          style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w600),
                          decoration: InputDecoration(
                            hintText: l10n.tartismaBasligiHint,
                            hintStyle: TextStyle(color: isDark ? Colors.grey[600] : Colors.grey[400], fontSize: 14),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide(color: borderColor)),
                            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide(color: borderColor)),
                            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: Colors.orange, width: 1.5)),
                            filled: true,
                            fillColor: isDark ? Colors.white.withValues(alpha: 0.03) : Colors.grey.withValues(alpha: 0.04),
                            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                          ),
                        ),
                        const SizedBox(height: 12),

                        // ─── MARKDOWN TOOLBAR & CONTENT BODY ───
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              l10n.tartismaIcerigi,
                              style: GoogleFonts.outfit(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: isDark ? Colors.grey[300] : Colors.grey[800],
                              ),
                            ),
                            // Quick formatting actions
                            Row(
                              children: [
                                _formatButton(Icons.format_bold_rounded, '**', '**', l10n.kalin),
                                _formatButton(Icons.format_italic_rounded, '*', '*', l10n.egik),
                                _formatButton(Icons.format_quote_rounded, '> ', '', l10n.alinti),
                                _formatButton(Icons.format_list_bulleted_rounded, '- ', '', l10n.liste),
                                _formatButton(Icons.code_rounded, '`', '`', l10n.kod),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        TextField(
                          controller: _contentController,
                          focusNode: _contentFocusNode,
                          maxLines: 8,
                          minLines: 5,
                          style: const TextStyle(fontSize: 14, height: 1.45),
                          decoration: InputDecoration(
                            hintText: l10n.tartismaIcerikHint,
                            hintStyle: TextStyle(color: isDark ? Colors.grey[600] : Colors.grey[400], fontSize: 13),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide(color: borderColor)),
                            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide(color: borderColor)),
                            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: Colors.orange, width: 1.5)),
                            filled: true,
                            fillColor: isDark ? Colors.white.withValues(alpha: 0.03) : Colors.grey.withValues(alpha: 0.04),
                            contentPadding: const EdgeInsets.all(16),
                          ),
                        ),
                        const SizedBox(height: 16),

                        // ─── ATTACHED STORY PREVIEW (IF ANY) ───
                        if (_attachedStoryId != null) ...[
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.orange.withValues(alpha: 0.08),
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: Colors.orange.withValues(alpha: 0.3)),
                            ),
                            child: Row(
                              children: [
                                if (_attachedStoryCover != null && _attachedStoryCover!.isNotEmpty)
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: Image.network(_attachedStoryCover!, width: 44, height: 60, fit: BoxFit.cover),
                                  )
                                else
                                  Container(
                                    width: 44,
                                    height: 60,
                                    decoration: BoxDecoration(color: Colors.orange.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(8)),
                                    child: const Icon(Icons.menu_book_rounded, color: Colors.orange),
                                  ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        l10n.bagliHikaye,
                                        style: GoogleFonts.outfit(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.orange),
                                      ),
                                      Text(
                                        _attachedStoryTitle ?? l10n.isimsizHikaye,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 14),
                                      ),
                                    ],
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.close_rounded, size: 18),
                                  onPressed: () => setState(() {
                                    _attachedStoryId = null;
                                    _attachedStoryTitle = null;
                                    _attachedStoryCover = null;
                                  }),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 14),
                        ],

                        // ─── IMAGE PREVIEW (IF ANY) ───
                        if (_selectedImageBytes != null) ...[
                          Container(
                            height: 160,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: borderColor),
                            ),
                            child: Stack(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(14),
                                  child: Image.memory(
                                    _selectedImageBytes!,
                                    width: double.infinity,
                                    height: 160,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                Positioned(
                                  top: 8,
                                  right: 8,
                                  child: CircleAvatar(
                                    backgroundColor: Colors.black.withValues(alpha: 0.6),
                                    radius: 16,
                                    child: IconButton(
                                      padding: EdgeInsets.zero,
                                      icon: const Icon(Icons.close_rounded, color: Colors.white, size: 16),
                                      onPressed: () => setState(() {
                                        _selectedImageBytes = null;
                                      }),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 14),
                        ],

                        // ─── ATTACHMENT ACTIONS & TAGS ───
                        Row(
                          children: [
                            OutlinedButton.icon(
                              onPressed: _pickImage,
                              icon: const Icon(Icons.image_outlined, size: 16),
                              label: Text(l10n.gorselEkle),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: isDark ? Colors.white70 : Colors.black87,
                                side: BorderSide(color: borderColor),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                              ),
                            ),
                            const SizedBox(width: 10),
                            OutlinedButton.icon(
                              onPressed: _showStoryPickerModal,
                              icon: const Icon(Icons.menu_book_rounded, size: 16),
                              label: Text(l10n.hikayeBagla),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: isDark ? Colors.white70 : Colors.black87,
                                side: BorderSide(color: borderColor),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),

                        // ─── TAGS INPUT ───
                        Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: _tagController,
                                onSubmitted: _addTag,
                                decoration: InputDecoration(
                                  hintText: l10n.etiketEkleHint,
                                  prefixIcon: const Icon(Icons.tag_rounded, size: 18),
                                  suffixIcon: IconButton(
                                    icon: const Icon(Icons.add_rounded),
                                    onPressed: () => _addTag(_tagController.text),
                                  ),
                                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: borderColor)),
                                  enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: borderColor)),
                                  contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                                ),
                              ),
                            ),
                          ],
                        ),
                        if (_tags.isNotEmpty) ...[
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            runSpacing: 6,
                            children: _tags.map((tag) {
                              return Chip(
                                label: Text('#$tag', style: const TextStyle(fontSize: 12)),
                                deleteIcon: const Icon(Icons.close, size: 14),
                                onDeleted: () => setState(() => _tags.remove(tag)),
                                backgroundColor: Colors.orange.withValues(alpha: 0.12),
                                side: BorderSide(color: Colors.orange.withValues(alpha: 0.3)),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                              );
                            }).toList(),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),

                // ─── DIALOG FOOTER ───
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 18),
                  decoration: BoxDecoration(
                    border: Border(top: BorderSide(color: borderColor)),
                    color: isDark ? Colors.black.withValues(alpha: 0.2) : Colors.grey.withValues(alpha: 0.05),
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(24),
                      bottomRight: Radius.circular(24),
                    ),
                  ),
                  child: Row(
                    children: [
                      // Keyboard shortcut hint
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                            decoration: BoxDecoration(
                              color: isDark ? Colors.white.withValues(alpha: 0.08) : Colors.grey.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(4),
                              border: Border.all(color: borderColor),
                            ),
                            child: Text('Ctrl + Enter', style: GoogleFonts.sourceCodePro(fontSize: 11, fontWeight: FontWeight.bold)),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            l10n.yayinlaKisaYol,
                            style: TextStyle(fontSize: 12, color: isDark ? Colors.grey[400] : Colors.grey[600]),
                          ),
                        ],
                      ),
                      const Spacer(),
                      TextButton(
                        onPressed: _isSubmitting ? null : () => Navigator.of(context).pop(),
                        style: TextButton.styleFrom(
                          foregroundColor: isDark ? Colors.grey[400] : Colors.grey[700],
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                        ),
                        child: Text(l10n.vazgec),
                      ),
                      const SizedBox(width: 12),
                      ElevatedButton.icon(
                        onPressed: _isSubmitting ? null : _submitPost,
                        icon: _isSubmitting
                            ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                            : const Icon(Icons.send_rounded, size: 18),
                        label: Text(
                          _isSubmitting ? l10n.yayinlaniyor : l10n.tartismayiYayinla,
                          style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                          foregroundColor: Colors.white,
                          elevation: 2,
                          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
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
    );
  }

  Widget _formatButton(IconData icon, String prefix, String suffix, String tooltip) {
    return IconButton(
      icon: Icon(icon, size: 18),
      tooltip: tooltip,
      splashRadius: 16,
      padding: const EdgeInsets.all(6),
      constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
      onPressed: () => _insertMarkdown(prefix, suffix),
    );
  }

  void _showStoryPickerModal() {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setModalState) {
          return Dialog(
            backgroundColor: isDark ? const Color(0xFF1E1D2E) : Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: Container(
              width: 500,
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.hikayeSec,
                    style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _storySearchController,
                    onChanged: (val) {
                      _searchStories(val);
                      setModalState(() {});
                    },
                    decoration: InputDecoration(
                      hintText: l10n.hikayeAraHint,
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                  const SizedBox(height: 16),
                  if (_isSearchingStories)
                    const Center(child: Padding(padding: EdgeInsets.all(20), child: CircularProgressIndicator()))
                  else if (_searchResults.isEmpty)
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Text(l10n.sonucBulunamadi, style: TextStyle(color: Colors.grey)),
                      ),
                    )
                  else
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxHeight: 300),
                      child: ListView.separated(
                        shrinkWrap: true,
                        itemCount: _searchResults.length,
                        separatorBuilder: (_, __) => const Divider(height: 1),
                        itemBuilder: (ctx, index) {
                          final story = _searchResults[index];
                          final title = story['title'] ?? l10n.isimsizHikaye;
                          final cover = story['coverImageUrl'] ?? '';

                          return ListTile(
                            leading: cover.isNotEmpty
                                ? ClipRRect(
                                    borderRadius: BorderRadius.circular(6),
                                    child: Image.network(cover, width: 36, height: 48, fit: BoxFit.cover),
                                  )
                                : const Icon(Icons.menu_book),
                            title: Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
                            onTap: () {
                              setState(() {
                                _attachedStoryId = story['id'];
                                _attachedStoryTitle = title;
                                _attachedStoryCover = cover;
                              });
                              Navigator.pop(ctx);
                            },
                          );
                        },
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
