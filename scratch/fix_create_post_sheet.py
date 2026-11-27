import os

file_path = r'c:\Projeler\Codex Surumler Kaynak Dosyalar\Codex_V3.1.13+42_Mac\lib\widgets\discussion\create_post_sheet.dart'

clean_content = '''import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../services/discussion_service.dart';
import '../../services/app_config_service.dart';
import '../../utils/image_operation_helper.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:any_link_preview/any_link_preview.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:io' as io;
import 'package:flutter/foundation.dart' show kIsWeb;

class CreatePostSheet extends StatefulWidget {
  final Map<String, dynamic>? initialStory;
  
  const CreatePostSheet({super.key, this.initialStory});

  @override
  State<CreatePostSheet> createState() => _CreatePostSheetState();
}

class _CreatePostSheetState extends State<CreatePostSheet> {
  final DiscussionService _service = DiscussionService();
  final TextEditingController _postController = TextEditingController();
  final ValueNotifier<int> _charCount = ValueNotifier<int>(0);
  final ImageOperationHelper _imageHelper = ImageOperationHelper();
  final String? _userPhotoUrl = FirebaseAuth.instance.currentUser?.photoURL;
  static const int _maxChars = 220;

  Map<String, dynamic>? _selectedStory;
  dynamic _selectedImage;
  bool _isPosting = false;
  String? _detectedUrl;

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
    _postController.dispose();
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
    final l10n = AppLocalizations.of(context)!;

    return Container(
      height: MediaQuery.of(context).size.height * 0.95,
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SafeArea(
        child: Column(
          children: [
            _buildHeader(l10n),
            const Divider(height: 1),
            _buildEditor(l10n),
            const Divider(height: 1),
            Padding(
              padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom),
              child: _buildToolbar(l10n),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(AppLocalizations l10n) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.close_rounded, size: 28),
            color: Colors.grey,
          ),
          Text(
            l10n.sharePost,
            style: GoogleFonts.inter(
              fontWeight: FontWeight.w700,
              fontSize: 18,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: ElevatedButton(
              onPressed: _isPosting
                  ? null
                  : () async {
                      if (_postController.text.trim().isNotEmpty ||
                          _selectedImage != null) {
                        setState(() => _isPosting = true);
                        try {
                          final currentLang = Localizations.localeOf(context).languageCode.toLowerCase();
                          String? imageUrl;
                          if (_selectedImage != null) {
                            imageUrl = await _imageHelper.uploadImage(
                              imageFile: _selectedImage,
                              folderName: 'discussions',
                            );
                          }

                          await _service.createPost(
                            _postController.text.trim(),
                            storyData: _selectedStory,
                            imageUrl: imageUrl,
                            linkUrl: _detectedUrl,
                            languageCode: currentLang,
                          );
                          if (mounted) Navigator.pop(context);
                        } catch (e) {
                          debugPrint("Post creation error: $e");
                          if (mounted) setState(() => _isPosting = false);
                        }
                      }
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    _postController.text.isEmpty && _selectedImage == null
                        ? Colors.grey.withOpacity(0.5)
                        : AppConfig.primaryColor,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24)),
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              ),
              child: _isPosting
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                          strokeWidth: 2, color: Colors.white))
                  : Text(l10n.sharePost,
                      style: GoogleFonts.inter(fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEditor(AppLocalizations l10n) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 22,
              backgroundImage:
                  _userPhotoUrl != null ? NetworkImage(_userPhotoUrl) : null,
              backgroundColor: Colors.grey[200],
              child: _userPhotoUrl == null ? const Icon(Icons.person) : null,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    controller: _postController,
                    maxLines: null,
                    autofocus: true,
                    maxLength: _maxChars,
                    style: GoogleFonts.inter(fontSize: 18),
                    decoration: InputDecoration(
                        hintText: l10n.discussionPlaceholder,
                        hintStyle: GoogleFonts.inter(color: Colors.grey),
                        border: InputBorder.none,
                        counterText: ""),
                    onChanged: (val) {
                      _charCount.value = val.length;
                    },
                  ),
                  if (_detectedUrl != null) _buildLinkPreviewCard(),
                  if (_selectedStory != null) _buildSelectedStoryPreview(),
                  if (_selectedImage != null) _buildImagePreview(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLinkPreviewCard() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final url = _detectedUrl!;

    return Container(
      margin: const EdgeInsets.only(top: 10),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: AnyLinkPreview(
              link: url.startsWith('http') ? url : 'https://$url',
              displayDirection: UIDirection.uiDirectionVertical,
              bodyMaxLines: 3,
              borderRadius: 12,
              removeElevation: true,
              boxShadow: const [],
              backgroundColor: isDark
                  ? Colors.white.withOpacity(0.05)
                  : Colors.grey.withOpacity(0.05),
              titleStyle: GoogleFonts.poppins(
                  color: isDark ? Colors.white : Colors.black87,
                  fontSize: 13,
                  fontWeight: FontWeight.w600),
              bodyStyle:
                  GoogleFonts.poppins(color: Colors.grey[500], fontSize: 11),
              placeholderWidget: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: isDark
                      ? Colors.white.withOpacity(0.05)
                      : Colors.grey.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Center(
                    child: CircularProgressIndicator(strokeWidth: 2)),
              ),
              errorWidget: GestureDetector(
                onTap: () => launchUrl(
                    Uri.parse(url.startsWith('http') ? url : 'https://$url')),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: isDark
                        ? Colors.white.withOpacity(0.05)
                        : Colors.grey.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                        color: isDark
                            ? Colors.white12
                            : Colors.grey.withOpacity(0.2)),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.link_rounded,
                          color: isDark ? Colors.white54 : Colors.grey,
                          size: 20),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(Uri.tryParse(url)?.host ?? url,
                                style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 12,
                                    color: isDark
                                        ? Colors.white
                                        : Colors.black87),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis),
                            Text(url,
                                style: GoogleFonts.poppins(
                                    fontSize: 10, color: Colors.grey[500]),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis),
                          ],
                        ),
                      ),
                      Icon(Icons.open_in_new,
                          size: 16, color: Colors.grey[400]),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            top: 4,
            right: 4,
            child: GestureDetector(
              onTap: () => setState(() => _detectedUrl = null),
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: Colors.black54,
                  shape: BoxShape.circle,
                ),
                child:
                    const Icon(Icons.close, color: Colors.white, size: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSelectedStoryPreview() {
    return Container(
      margin: const EdgeInsets.only(top: 10),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: AppConfig.primaryColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppConfig.primaryColor.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: Image.network(
              _selectedStory?['coverUrl'] ?? "",
              width: 40,
              height: 60,
              fit: BoxFit.cover,
              errorBuilder: (c, e, s) =>
                  Container(width: 40, height: 60, color: Colors.grey),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(_selectedStory?['title'] ?? "",
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(_selectedStory?['author'] ?? "",
                    style: const TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
          ),
          IconButton(
              icon: const Icon(Icons.close, size: 18),
              onPressed: () => setState(() => _selectedStory = null))
        ],
      ),
    );
  }

  Widget _buildImagePreview() {
    return Container(
      margin: const EdgeInsets.only(top: 12),
      height: 200,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.withOpacity(0.2)),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: kIsWeb
                ? Image.network(_selectedImage.path, fit: BoxFit.cover)
                : Image.file(_selectedImage as io.File, fit: BoxFit.cover),
          ),
          Positioned(
            top: 8,
            right: 8,
            child: GestureDetector(
              onTap: () => setState(() => _selectedImage = null),
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: Colors.black54,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.close, color: Colors.white, size: 18),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildToolbar(AppLocalizations l10n) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Row(
        children: [
          IconButton(
            icon: Icon(Icons.image_outlined, color: AppConfig.primaryColor),
            tooltip: l10n.addImage,
            onPressed: () async {
              final img = await _imageHelper.pickImage();
              if (img != null) setState(() => _selectedImage = img);
            },
          ),
          IconButton(
            icon: const Icon(Icons.book_outlined, color: Colors.orange),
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
              return Row(
                children: [
                  Text(
                    "$charCount / $_maxChars",
                    style: TextStyle(
                      fontSize: 12,
                      color: charCount >= _maxChars ? Colors.red : Colors.grey,
                      fontWeight: charCount >= _maxChars
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      CircularProgressIndicator(
                        value: progress,
                        strokeWidth: 2,
                        backgroundColor: Colors.grey[200],
                        color: progress > 0.9
                            ? Colors.red
                            : AppConfig.primaryColor,
                      ),
                      if (progress > 0.8)
                        Text("${_maxChars - charCount}",
                            style: const TextStyle(
                                fontSize: 10, fontWeight: FontWeight.bold)),
                    ],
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
    TextEditingController searchController = TextEditingController();

    final res = await showModalBottomSheet<Map<String, dynamic>>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) {
        return DraggableScrollableSheet(
          initialChildSize: 0.8,
          minChildSize: 0.5,
          maxChildSize: 0.95,
          expand: false,
          builder: (context, scrollController) {
            return StatefulBuilder(builder: (context, setPickerState) {
              return Column(
                children: [
                  Center(
                      child: Container(
                          margin: const EdgeInsets.symmetric(vertical: 10),
                          width: 40,
                          height: 4,
                          decoration: BoxDecoration(
                              color: Colors.grey[400],
                              borderRadius: BorderRadius.circular(10)))),
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: TextField(
                      controller: searchController,
                      decoration: InputDecoration(
                        hintText: l10n.searchInStories,
                        prefixIcon: const Icon(Icons.search),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12)),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 12),
                      ),
                      onChanged: (val) {
                        setPickerState(() {});
                      },
                    ),
                  ),
                  Expanded(
                    child: StreamBuilder<QuerySnapshot>(
                      stream: FirebaseFirestore.instance
                          .collection('stories')
                          .where('isPublished', isEqualTo: true)
                          .limit(30)
                          .snapshots(),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState == ConnectionState.waiting) {
                          return const Center(child: CircularProgressIndicator());
                        }
                        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                          return Center(child: Text(l10n.noStoriesFound));
                        }
                        final docs = snapshot.data!.docs.where((doc) {
                          final data = doc.data() as Map<String, dynamic>;
                          final title = (data['title'] ?? '').toString().toLowerCase();
                          return title.contains(searchController.text.toLowerCase());
                        }).toList();

                        if (docs.isEmpty) {
                          return Center(child: Text(l10n.noStoriesFound));
                        }

                        return ListView.builder(
                          controller: scrollController,
                          itemCount: docs.length,
                          itemBuilder: (context, index) {
                            final doc = docs[index];
                            final story = doc.data() as Map<String, dynamic>;
                            story['id'] = doc.id;
                            return ListTile(
                              leading: story['coverUrl'] != null
                                  ? ClipRRect(
                                      borderRadius: BorderRadius.circular(6),
                                      child: Image.network(
                                        story['coverUrl'],
                                        width: 40,
                                        height: 55,
                                        fit: BoxFit.cover,
                                        errorBuilder: (_, __, ___) => Container(
                                            width: 40,
                                            height: 55,
                                            color: Colors.grey[800]),
                                      ),
                                    )
                                  : Container(
                                      width: 40,
                                      height: 55,
                                      color: Colors.grey[800],
                                      child: const Icon(Icons.book, size: 20)),
                              title: Text(story['title'] ?? l10n.untitled,
                                  maxLines: 1, overflow: TextOverflow.ellipsis),
                              subtitle: Text(story['author'] ?? l10n.anonymous),
                              onTap: () => Navigator.pop(ctx, story),
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              );
            });
          },
        );
      },
    );
    searchController.dispose();
    return res;
  }
}
'''

with open(file_path, 'w', encoding='utf-8') as f:
    f.write(clean_content)

print("Successfully wrote create_post_sheet.dart")
