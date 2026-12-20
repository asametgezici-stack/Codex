import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../services/discussion_service.dart';
import '../../utils/image_operation_helper.dart';
import '../common/codex_cached_image.dart';
import '../skeleton/skeleton_loaders.dart';
import 'package:any_link_preview/any_link_preview.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:io' as io;
import 'package:flutter/foundation.dart' show kIsWeb;
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_bento.dart';
import '../mobile/folio_buttons.dart';

class CreatePostSheet extends StatefulWidget {
  final Map<String, dynamic>? initialStory;
  
  const CreatePostSheet({super.key, this.initialStory});

  @override
  State<CreatePostSheet> createState() => _CreatePostSheetState();
}

class _CreatePostSheetState extends State<CreatePostSheet> {
  final DiscussionService _service = DiscussionService();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _postController = TextEditingController();
  final TextEditingController _tagController = TextEditingController();
  final ValueNotifier<int> _charCount = ValueNotifier<int>(0);
  final ImageOperationHelper _imageHelper = ImageOperationHelper();
  final String? _userPhotoUrl = FirebaseAuth.instance.currentUser?.photoURL;
  static const int _maxChars = 5000;

  Map<String, dynamic>? _selectedStory;
  dynamic _selectedImage;
  bool _isPosting = false;
  String? _detectedUrl;
  String _selectedCategory = 'general';
  final List<String> _tags = [];

  static final RegExp _urlRegex = RegExp(
    r"(https?:\/\/(?:www\.|(?!www))[a-zA-Z0-9][a-zA-Z0-9-]+[a-zA-Z0-9]\.[^\s]{2,}|www\.[a-zA-Z0-9][a-zA-Z0-9-]+[a-zA-Z0-9]\.[^\s]{2,}|https?:\/\/(?:www\.|(?!www))[a-zA-Z0-9]+\.[^\s]{2,}|www\.[a-zA-Z0-9]+\.[^\s]{2,})",
    caseSensitive: false,
  );

  @override
  void initState() {
    super.initState();
    if (widget.initialStory != null) {
      _selectedStory = widget.initialStory;
    }
    _postController.addListener(_detectUrl);
  }

  @override
  void dispose() {
    _postController.removeListener(_detectUrl);
    _titleController.dispose();
    _postController.dispose();
    _tagController.dispose();
    _charCount.dispose();
    super.dispose();
  }

  void _detectUrl() {
    final text = _postController.text;
    final match = _urlRegex.firstMatch(text);
    if (match != null && _detectedUrl == null) {
      final url = match.group(0)!;
      setState(() => _detectedUrl = url);
      // Remove URL from text after a short delay to avoid cursor issues
      Future.microtask(() {
        final cleaned = text.replaceAll(url, '').trim();
        _postController.text = cleaned;
        _postController.selection = TextSelection.fromPosition(
          TextPosition(offset: cleaned.length),
        );
        _charCount.value = cleaned.length;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.folio;
    final l10n = AppLocalizations.of(context)!;

    return Container(
      height: MediaQuery.of(context).size.height * 0.94,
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
      child: SafeArea(
        child: Column(
          children: [
            _buildHeader(t, l10n),
            Divider(height: 1, color: t.borderSubtle),
            _buildEditor(t, l10n),
            Divider(height: 1, color: t.borderSubtle),
            Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
              ),
              child: _buildToolbar(t, l10n),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(FolioTokens t, AppLocalizations l10n) {
    final canSubmit = _postController.text.trim().isNotEmpty ||
        _selectedImage != null ||
        (_detectedUrl != null && _detectedUrl!.trim().isNotEmpty);
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      child: Column(
        children: [
          Container(
            width: 38,
            height: 4,
            decoration: BoxDecoration(
              color: t.borderSubtle,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              FolioIconButton(
                icon: Icons.close_rounded,
                size: 38,
                onPressed: () => Navigator.pop(context),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: FolioMonoBadge(
                    label: folioUpper(context, l10n.sharePost),
                    backgroundColor: t.petrolTeal.withValues(alpha: 0.14),
                    textColor: t.petrolTeal,
                    fontSize: 12,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 11,
                      vertical: 5,
                    ),
                  ),
                ),
              ),
              FolioTactileButton(
                label: l10n.sharePost,
                height: 38,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                borderRadius: FolioMetrics.capsuleRadius,
                variant: canSubmit
                    ? FolioButtonVariant.primaryCoral
                    : FolioButtonVariant.tonalSurface,
                phase: _isPosting
                    ? FolioButtonPhase.loading
                    : FolioButtonPhase.idle,
                onPressed: (_isPosting || !canSubmit)
                    ? null
                    : () async {
                        setState(() => _isPosting = true);
                        try {
                          final currentLang = Localizations.localeOf(context)
                              .languageCode
                              .toLowerCase();
                          String? imageUrl;
                          if (_selectedImage != null) {
                            imageUrl = await _imageHelper.uploadImage(
                              imageFile: _selectedImage,
                              folderName: 'discussions',
                            );
                          }
                          final rawBody = _postController.text.trim();
                          final safeContent = rawBody.isNotEmpty
                              ? rawBody
                              : (_detectedUrl ?? '');
                          final rawTitle = _titleController.text.trim();

                          await _service.createPost(
                            safeContent,
                            storyData: _selectedStory,
                            imageUrl: imageUrl,
                            linkUrl: _detectedUrl,
                            languageCode: currentLang,
                            title: rawTitle.isNotEmpty ? rawTitle : null,
                            category: _selectedCategory,
                            tags: _tags.isNotEmpty ? List<String>.from(_tags) : null,
                          );
                          if (mounted) Navigator.pop(context);
                        } catch (e) {
                          debugPrint("Post creation error: $e");
                          if (mounted) setState(() => _isPosting = false);
                        }
                      },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEditor(FolioTokens t, AppLocalizations l10n) {
    final categories = <MapEntry<String, String>>[
      MapEntry('general', l10n.all),
      MapEntry('review', l10n.comments),
      MapEntry('recommendation', l10n.discover),
      MapEntry('writing_craft', l10n.write),
      MapEntry('question', l10n.helpSupport),
    ];
    return Expanded(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Category Selector Chips
            SizedBox(
              height: 34,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (_, idx) {
                  final entry = categories[idx];
                  final selected = _selectedCategory == entry.key;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedCategory = entry.key),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 11, vertical: 5),
                      decoration: BoxDecoration(
                        color: selected ? t.signalCoral : t.surfaceElevated,
                        borderRadius: BorderRadius.circular(
                            FolioMetrics.capsuleRadius),
                        border: Border.all(
                          color: selected ? t.signalCoral : t.borderSubtle,
                          width: FolioMetrics.hairline,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        folioUpper(context, entry.value),
                        style: FolioTypography.mono(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: selected ? Colors.white : t.inkSecondary,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 14),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CodexAvatar(
                  imageUrl: _userPhotoUrl,
                  name: FirebaseAuth.instance.currentUser?.displayName ??
                      l10n.birOkur,
                  radius: 22,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Optional Discussion Title
                      TextField(
                        controller: _titleController,
                        maxLength: 120,
                        style: FolioTypography.display(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: t.inkPrimary,
                        ),
                        decoration: InputDecoration(
                          hintText: l10n.webTitleOptional,
                          hintStyle: FolioTypography.display(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            color: t.inkMuted.withValues(alpha: 0.7),
                          ),
                          border: InputBorder.none,
                          isDense: true,
                          contentPadding: const EdgeInsets.only(bottom: 8),
                          counterText: "",
                        ),
                      ),
                      Divider(height: 1, color: t.borderSubtle),
                      const SizedBox(height: 6),
                      TextField(
                        controller: _postController,
                        maxLines: null,
                        minLines: 4,
                        autofocus: true,
                        maxLength: _maxChars,
                        style: FolioTypography.body(
                          fontSize: 16,
                          color: t.inkPrimary,
                          height: 1.5,
                        ),
                        decoration: InputDecoration(
                          hintText: l10n.discussionPlaceholder,
                          hintStyle: FolioTypography.body(
                            fontSize: 16,
                            color: t.inkMuted,
                          ),
                          border: InputBorder.none,
                          counterText: "",
                        ),
                        onChanged: (val) {
                          _charCount.value = val.length;
                          setState(() {});
                        },
                      ),
                      // Optional Tags Input Row
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          ..._tags.map(
                            (tag) => Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 9, vertical: 4),
                              decoration: BoxDecoration(
                                color: t.petrolTeal.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(
                                    FolioMetrics.capsuleRadius),
                                border: Border.all(
                                  color: t.petrolTeal.withValues(alpha: 0.3),
                                  width: FolioMetrics.hairline,
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    '#$tag',
                                    style: FolioTypography.mono(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                      color: t.petrolTeal,
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  GestureDetector(
                                    onTap: () =>
                                        setState(() => _tags.remove(tag)),
                                    child: Icon(Icons.close_rounded,
                                        size: 13, color: t.petrolTeal),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          if (_tags.length < 5)
                            SizedBox(
                              width: 140,
                              child: TextField(
                                controller: _tagController,
                                style: FolioTypography.mono(
                                  fontSize: 11.5,
                                  color: t.inkPrimary,
                                ),
                                decoration: InputDecoration(
                                  hintText: '#${l10n.tags}',
                                  hintStyle: FolioTypography.mono(
                                    fontSize: 11,
                                    color: t.inkMuted,
                                  ),
                                  isDense: true,
                                  contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 6),
                                  filled: true,
                                  fillColor: t.surfaceElevated,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(
                                        FolioMetrics.capsuleRadius),
                                    borderSide:
                                        BorderSide(color: t.borderSubtle),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(
                                        FolioMetrics.capsuleRadius),
                                    borderSide:
                                        BorderSide(color: t.borderSubtle),
                                  ),
                                ),
                                onSubmitted: (raw) {
                                  final clean = raw
                                      .trim()
                                      .replaceAll('#', '')
                                      .replaceAll(RegExp(r'\s+'), '_');
                                  if (clean.isNotEmpty &&
                                      !_tags.contains(clean) &&
                                      _tags.length < 5) {
                                    setState(() => _tags.add(clean));
                                  }
                                  _tagController.clear();
                                },
                              ),
                            ),
                        ],
                      ),
                      if (_detectedUrl != null) _buildLinkPreviewCard(t),
                      if (_selectedStory != null) _buildSelectedStoryPreview(t),
                      if (_selectedImage != null) _buildImagePreview(t),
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

  Widget _buildLinkPreviewCard(FolioTokens t) {
    final url = _detectedUrl!;

    return Container(
      margin: const EdgeInsets.only(top: 10),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
            child: AnyLinkPreview(
              link: url.startsWith('http') ? url : 'https://$url',
              displayDirection: UIDirection.uiDirectionVertical,
              bodyMaxLines: 3,
              borderRadius: FolioMetrics.midRadius,
              removeElevation: true,
              boxShadow: const [],
              backgroundColor: t.surfaceElevated,
              titleStyle: FolioTypography.body(
                color: t.inkPrimary,
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
              bodyStyle:
                  FolioTypography.body(color: t.inkSecondary, fontSize: 11.5),
              placeholderWidget: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: t.surfaceElevated,
                  borderRadius:
                      BorderRadius.circular(FolioMetrics.midRadius),
                  border: Border.all(color: t.borderSubtle),
                ),
                child: Center(
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: t.signalCoral,
                  ),
                ),
              ),
              errorWidget: FolioBentoCard(
                onTap: () => launchUrl(
                    Uri.parse(url.startsWith('http') ? url : 'https://$url')),
                padding: const EdgeInsets.all(12),
                borderRadius: FolioMetrics.midRadius,
                backgroundColor: t.surfaceElevated,
                child: Row(
                  children: [
                    Icon(Icons.link_rounded, color: t.petrolTeal, size: 20),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            Uri.tryParse(url)?.host ?? url,
                            style: FolioTypography.body(
                              fontWeight: FontWeight.w700,
                              fontSize: 12.5,
                              color: t.inkPrimary,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            url,
                            style: FolioTypography.mono(
                              fontSize: 10.5,
                              color: t.inkSecondary,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    Icon(Icons.open_in_new_rounded,
                        size: 16, color: t.inkMuted),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            top: 6,
            right: 6,
            child: FolioIconButton(
              icon: Icons.close_rounded,
              size: 28,
              backgroundColor: t.contrastBlock,
              borderColor: t.contrastBlock,
              iconColor: t.contrastInk,
              onPressed: () => setState(() => _detectedUrl = null),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSelectedStoryPreview(FolioTokens t) {
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: FolioBentoCard(
        padding: const EdgeInsets.all(10),
        borderRadius: FolioMetrics.midRadius,
        backgroundColor: t.surfaceElevated,
        borderColor: t.signalCoral.withValues(alpha: 0.45),
        enableHaptics: false,
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(FolioMetrics.innerRadius),
              child: Image.network(
                _selectedStory?['coverUrl'] ?? "",
                width: 42,
                height: 60,
                fit: BoxFit.cover,
                errorBuilder: (c, e, s) => Container(
                  width: 42,
                  height: 60,
                  color: t.surfaceCard,
                  child: Icon(Icons.menu_book_rounded, color: t.inkMuted),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _selectedStory?['title'] ?? "",
                    style: FolioTypography.body(
                      fontWeight: FontWeight.w700,
                      color: t.inkPrimary,
                      fontSize: 13.5,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    _selectedStory?['author'] ?? "",
                    style: FolioTypography.body(
                      fontSize: 12,
                      color: t.inkSecondary,
                    ),
                  ),
                ],
              ),
            ),
            FolioIconButton(
              icon: Icons.close_rounded,
              size: 30,
              onPressed: () => setState(() => _selectedStory = null),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImagePreview(FolioTokens t) {
    return Container(
      margin: const EdgeInsets.only(top: 12),
      height: 200,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
        border: Border.all(color: t.borderSubtle),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
            child: kIsWeb
                ? Image.network(_selectedImage.path, fit: BoxFit.cover)
                : Image.file(_selectedImage as io.File, fit: BoxFit.cover),
          ),
          Positioned(
            top: 8,
            right: 8,
            child: FolioIconButton(
              icon: Icons.close_rounded,
              size: 32,
              backgroundColor: t.contrastBlock,
              borderColor: t.contrastBlock,
              iconColor: t.contrastInk,
              onPressed: () => setState(() => _selectedImage = null),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildToolbar(FolioTokens t, AppLocalizations l10n) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      child: Row(
        children: [
          FolioIconButton(
            icon: Icons.image_outlined,
            size: 40,
            iconColor: t.petrolTeal,
            tooltip: l10n.addImage,
            onPressed: () async {
              final img = await _imageHelper.pickImage();
              if (img != null) setState(() => _selectedImage = img);
            },
          ),
          const SizedBox(width: 8),
          FolioIconButton(
            icon: Icons.book_outlined,
            size: 40,
            iconColor: t.signalCoral,
            tooltip: l10n.selectStory,
            onPressed: () async {
              final result = await _showStoryPicker(context, l10n);
              if (result != null) setState(() => _selectedStory = result);
            },
          ),
          const Spacer(),
          ValueListenableBuilder<int>(
            valueListenable: _charCount,
            builder: (context, charCount, child) {
              final double progress = charCount / _maxChars;
              final Color ringColor =
                  progress > 0.9 ? t.statusDanger : t.signalCoral;
              return Row(
                children: [
                  Text(
                    "$charCount / $_maxChars",
                    style: FolioTypography.mono(
                      fontSize: 11,
                      color: charCount >= _maxChars
                          ? t.statusDanger
                          : t.inkSecondary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(width: 10),
                  SizedBox(
                    width: 24,
                    height: 24,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CircularProgressIndicator(
                          value: progress.clamp(0.0, 1.0),
                          strokeWidth: 2.2,
                          backgroundColor: t.borderSubtle,
                          color: ringColor,
                        ),
                        if (progress > 0.8)
                          Text(
                            "${_maxChars - charCount}",
                            style: FolioTypography.mono(
                              fontSize: 8.5,
                              fontWeight: FontWeight.w700,
                              color: t.inkPrimary,
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Future<Map<String, dynamic>?> _showStoryPicker(
      BuildContext context, AppLocalizations l10n) async {
    final TextEditingController searchController = TextEditingController();
    // Single cached fetch per modal open (eliminates per-keystroke StreamBuilder re-reads!)
    final Future<QuerySnapshot> storiesFuture = FirebaseFirestore.instance
        .collection('stories')
        .where('isPublished', isEqualTo: true)
        .limit(30)
        .get();

    final res = await showModalBottomSheet<Map<String, dynamic>>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        final t = ctx.folio;
        return DraggableScrollableSheet(
          initialChildSize: 0.8,
          minChildSize: 0.5,
          maxChildSize: 0.95,
          expand: false,
          builder: (context, scrollController) {
            return Container(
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
              child: StatefulBuilder(builder: (context, setPickerState) {
                return Column(
                  children: [
                    Center(
                      child: Container(
                        margin: const EdgeInsets.symmetric(vertical: 12),
                        width: 38,
                        height: 4,
                        decoration: BoxDecoration(
                          color: t.borderSubtle,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                      child: Container(
                        decoration: BoxDecoration(
                          color: t.surfaceElevated,
                          borderRadius:
                              BorderRadius.circular(FolioMetrics.midRadius),
                          border: Border.all(color: t.borderSubtle),
                        ),
                        child: TextField(
                          controller: searchController,
                          style: FolioTypography.body(
                            color: t.inkPrimary,
                            fontSize: 14,
                          ),
                          decoration: InputDecoration(
                            hintText: l10n.searchInStories,
                            hintStyle: FolioTypography.body(color: t.inkMuted),
                            prefixIcon: Icon(Icons.search_rounded,
                                color: t.inkSecondary),
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 12),
                          ),
                          onChanged: (val) {
                            setPickerState(() {});
                          },
                        ),
                      ),
                    ),
                    Expanded(
                      child: FutureBuilder<QuerySnapshot>(
                        future: storiesFuture,
                        builder: (context, snapshot) {
                          if (snapshot.connectionState ==
                              ConnectionState.waiting) {
                            return const SearchResultSkeleton(count: 4);
                          }
                          if (!snapshot.hasData ||
                              snapshot.data!.docs.isEmpty) {
                            return Center(
                              child: Text(
                                l10n.noStoriesFound,
                                style:
                                    FolioTypography.body(color: t.inkSecondary),
                              ),
                            );
                          }
                          final docs = snapshot.data!.docs.where((doc) {
                            final data = doc.data() as Map<String, dynamic>;
                            final title =
                                (data['title'] ?? '').toString().toLowerCase();
                            return title.contains(
                                searchController.text.toLowerCase());
                          }).toList();

                          if (docs.isEmpty) {
                            return Center(
                              child: Text(
                                l10n.noStoriesFound,
                                style:
                                    FolioTypography.body(color: t.inkSecondary),
                              ),
                            );
                          }

                          return ListView.separated(
                            controller: scrollController,
                            padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                            itemCount: docs.length,
                            separatorBuilder: (_, __) =>
                                const SizedBox(height: 8),
                            itemBuilder: (context, index) {
                              final doc = docs[index];
                              final story = doc.data() as Map<String, dynamic>;
                              story['id'] = doc.id;
                              return FolioBentoCard(
                                onTap: () => Navigator.pop(ctx, story),
                                padding: const EdgeInsets.all(10),
                                borderRadius: FolioMetrics.midRadius,
                                backgroundColor: t.surfaceElevated,
                                child: Row(
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(
                                          FolioMetrics.innerRadius),
                                      child: story['coverUrl'] != null
                                          ? Image.network(
                                              story['coverUrl'],
                                              width: 40,
                                              height: 55,
                                              fit: BoxFit.cover,
                                              errorBuilder: (_, __, ___) =>
                                                  Container(
                                                width: 40,
                                                height: 55,
                                                color: t.surfaceCard,
                                                child: Icon(
                                                    Icons.menu_book_rounded,
                                                    color: t.inkMuted,
                                                    size: 18),
                                              ),
                                            )
                                          : Container(
                                              width: 40,
                                              height: 55,
                                              color: t.surfaceCard,
                                              child: Icon(
                                                Icons.menu_book_rounded,
                                                size: 18,
                                                color: t.inkMuted,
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
                                            story['title'] ?? l10n.untitled,
                                            style: FolioTypography.body(
                                              fontWeight: FontWeight.w700,
                                              fontSize: 14,
                                              color: t.inkPrimary,
                                            ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            story['author'] ?? l10n.anonymous,
                                            style: FolioTypography.body(
                                              fontSize: 12,
                                              color: t.inkSecondary,
                                            ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ],
                                      ),
                                    ),
                                    Icon(Icons.chevron_right_rounded,
                                        color: t.inkMuted),
                                  ],
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ],
                );
              }),
            );
          },
        );
      },
    );
    searchController.dispose();
    return res;
  }
}
