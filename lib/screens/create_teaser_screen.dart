import 'dart:io' as io;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../models/story_teaser.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/skeleton/skeleton_loaders.dart';

import 'web/codys/web_create_codys_screen.dart';

class CreateTeaserScreen extends StatefulWidget {
  final String storyId;
  final Map<String, dynamic> storyData;
  final String? initialText;
  final String? storyAuthorName;

  const CreateTeaserScreen({
    super.key,
    required this.storyId,
    required this.storyData,
    this.initialText,
    this.storyAuthorName,
  });

  @override
  State<CreateTeaserScreen> createState() => _CreateTeaserScreenState();
}

class _CreateTeaserScreenState extends State<CreateTeaserScreen> {
  AppLocalizations get l10n => AppLocalizations.of(context)!;

  final TextEditingController _teaserController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final ImagePicker _picker = ImagePicker();

  dynamic _selectedImage; // Can be File or XFile
  List<String> _selectedColors = ["#1A2980", "#26D0CE"];
  bool _isUploading = false;

  // --- Story Selection State ---
  String? _selectedStoryId;
  Map<String, dynamic>? _selectedStoryData;
  List<DocumentSnapshot> _userStories = [];
  bool _isLoadingStories = true;

  final List<List<String>> _gradientPresets = [
    ["#1A2980", "#26D0CE"],
    ["#FF416C", "#FF4B2B"],
    ["#a18cd1", "#fbc2eb"],
    ["#fbd3e9", "#bb377d"],
    ["#11998e", "#38ef7d"],
    ["#000000", "#434343"],
    ["#f12711", "#f5af19"],
    ["#8E2DE2", "#4A00E0"],
    ["#1A2980", "#26D0CE", "#6A11CB"], // 3-color example
    ["#FF0099", "#493240", "#FF0099"], // 3-color example
  ];

  final List<String> _paletteColors = [
    "#FF0000",
    "#00FF00",
    "#0000FF",
    "#FFFF00",
    "#FF00FF",
    "#00FFFF",
    "#000000",
    "#FFFFFF",
    "#FF5722",
    "#4CAF50",
    "#2196F3",
    "#9C27B0",
    "#795548",
    "#607D8B",
    "#FFC107",
    "#E91E63",
    "#00BCD4",
    "#8BC34A"
  ];

  @override
  void initState() {
    super.initState();

    if (widget.initialText != null) {
      _teaserController.text = widget.initialText!;
    }

    // If a specific story was passed, use it, else fetch list
    if (widget.storyId != "pending") {
      _selectedStoryId = widget.storyId;
      _selectedStoryData = widget.storyData;
      _isLoadingStories = false;
    } else {
      _fetchUserStories();
    }
  }

  Future<void> _fetchUserStories() async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) return;

      final snapshot = await FirebaseFirestore.instance
          .collection('stories')
          .where('authorId', isEqualTo: user.uid)
          .where('isPublished', isEqualTo: true)
          .get();

      if (mounted) {
        setState(() {
          _userStories = snapshot.docs;
          if (_userStories.isNotEmpty) {
            _selectedStoryId = _userStories.first.id;
            _selectedStoryData =
                _userStories.first.data() as Map<String, dynamic>;
          }
          _isLoadingStories = false;
        });
      }
    } catch (e) {
      debugPrint("Error fetching stories: $e");
      if (mounted) setState(() => _isLoadingStories = false);
    }
  }

  @override
  void dispose() {
    _teaserController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    try {
      final XFile? image = await _picker.pickImage(
          source: ImageSource.gallery, imageQuality: 80);
      if (image != null) {
        setState(() {
          _selectedImage = kIsWeb ? image : io.File(image.path);
        });
      }
    } catch (e) {
      debugPrint("Görsel seçme hatası: $e");
    }
  }

  Future<void> _publishTeaser() async {
    if (_teaserController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.lutfenBirAlintiVeya1)),
      );
      return;
    }

    /* 
    if (_selectedStoryId == null) {
        final l10n = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.lutfenBirHikayeSecin)),
      );
      return;
    }
    */

    setState(() {
      _isUploading = true;
    });

    try {
      final User? user = FirebaseAuth.instance.currentUser;
      final l10n = AppLocalizations.of(context)!;
      if (user == null) throw Exception(l10n.unknown);

      String? backgroundImageUrl;

      if (_selectedImage != null) {
        final ref = FirebaseStorage.instance
            .ref()
            .child('story_teasers_media/${_selectedStoryId ?? 'independent'}_${DateTime.now().millisecondsSinceEpoch}.jpg');
        
        if (kIsWeb) {
          final bytes = await (_selectedImage as XFile).readAsBytes();
          await ref.putData(bytes, SettableMetadata(contentType: 'image/jpeg'));
        } else {
          await ref.putFile(_selectedImage! as io.File);
        }
        backgroundImageUrl = await ref.getDownloadURL();
      }

      final teaser = StoryTeaser(
        id: "", // Let firestore auto-generate
        storyId: _selectedStoryId, // Now optional
        authorId: user.uid,
        authorName: user.displayName ?? l10n.googleUser,
        authorPic: user.photoURL,
        storyTitle: _selectedStoryData?['title'], // Now optional
        storyAuthorName: widget.storyAuthorName ??
            _selectedStoryData?['authorName'] ??
            _selectedStoryData?['author'],
        teaserText: _teaserController.text.trim(),
        description: _descriptionController.text.trim().isEmpty
            ? null
            : _descriptionController.text.trim(),
        backgroundImageUrl: backgroundImageUrl, // From picker or null
        gradientColors: _selectedColors,
        likesCount: 0,
        viewsCount: 0,
        createdAt: DateTime.now(),
      );

      // Save to Firestore
      final docRef = await FirebaseFirestore.instance
          .collection('story_teasers')
          .add(teaser.toMap());

      if (mounted) {
          final l10n = AppLocalizations.of(context)!;
        setState(() {
          _isUploading = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(l10n.codySuccess),
              backgroundColor: Colors.green),
        );
        Navigator.pop(context, docRef.id);
      }
    } catch (e) {
      if (mounted) {
          final l10n = AppLocalizations.of(context)!;
        setState(() {
          _isUploading = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(l10n.error(e.toString())), backgroundColor: Colors.red),
        );
      }
    }
  }

  Color _hexToColor(String hex) {
    return Color(int.parse(hex.replaceFirst('#', '0xff')));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (kIsWeb) {
      return WebCreateCodysScreen(
        storyId: widget.storyId,
        storyData: widget.storyData,
        initialText: widget.initialText,
        storyAuthorName: widget.storyAuthorName,
      );
    }

    final t = context.folio;
    return Scaffold(
      backgroundColor: t.bgCanvas,
      appBar: AppBar(
        backgroundColor: t.surfaceCard,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.only(left: 12),
          child: Center(
            child: FolioIconButton(
              icon: Icons.close_rounded,
              size: 40,
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ),
        title: Row(
          children: [
            Flexible(
              child: Text(
                l10n.createCody,
                overflow: TextOverflow.ellipsis,
                style: FolioTypography.display(
                  color: t.inkPrimary,
                  fontSize: 18,
                ),
              ),
            ),
            const SizedBox(width: 8),
            FolioMonoBadge(
              label: "CODY'S",
              backgroundColor: t.signalCoral.withValues(alpha: 0.12),
              textColor: t.signalCoral,
              borderColor: t.signalCoral.withValues(alpha: 0.3),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Center(
              child: FolioTactileButton(
                label: l10n.publish,
                variant: FolioButtonVariant.primaryCoral,
                phase: _isUploading
                    ? FolioButtonPhase.loading
                    : FolioButtonPhase.idle,
                height: 38,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                onPressed: _isUploading ? null : _publishTeaser,
              ),
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: t.borderSubtle, height: 1),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. LIVE PREVIEW CARD SECTION
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 20),
              color: t.bgCanvas,
              child: Column(
                children: [
                  FolioMonoBadge(
                    label: l10n.livePreview.toUpperCase(),
                    backgroundColor: t.surfaceCard,
                    textColor: t.inkMuted,
                    borderColor: t.borderSubtle,
                  ),
                  const SizedBox(height: 14),
                  Center(
                    child: Container(
                      width: MediaQuery.of(context).size.width * 0.65,
                      height:
                          (MediaQuery.of(context).size.width * 0.65) * (16 / 9),
                      decoration: BoxDecoration(
                        borderRadius:
                            BorderRadius.circular(FolioMetrics.outerRadius),
                        border: Border.all(
                          color: t.signalCoral.withValues(alpha: 0.45),
                          width: 1.5,
                        ),
                      ),
                      child: ClipRRect(
                        borderRadius:
                            BorderRadius.circular(FolioMetrics.outerRadius - 1),
                        child: Stack(
                          children: [
                            if (_selectedImage != null)
                              Positioned.fill(
                                  child: kIsWeb
                                      ? Image.network(
                                          (_selectedImage as XFile).path,
                                          fit: BoxFit.cover)
                                      : Image.file(_selectedImage! as io.File,
                                          fit: BoxFit.cover))
                            else
                              Positioned.fill(
                                child: Container(
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: _selectedColors
                                          .map((c) => _hexToColor(c))
                                          .toList(),
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                    ),
                                  ),
                                ),
                              ),
                            Positioned.fill(
                              child: Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      Colors.black.withValues(alpha: 0.0),
                                      Colors.black.withValues(alpha: 0.62)
                                    ],
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                  ),
                                ),
                              ),
                            ),
                            Center(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 20.0),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      _teaserController.text.trim().isEmpty
                                          ? l10n.quoteHint
                                          : _teaserController.text.trim(),
                                      textAlign: TextAlign.center,
                                      style: GoogleFonts.merriweather(
                                        color: Colors.white,
                                        fontSize: 16,
                                        height: 1.4,
                                        fontWeight: FontWeight.w600,
                                        shadows: [
                                          Shadow(
                                              color: Colors.black
                                                  .withValues(alpha: 0.5),
                                              blurRadius: 8)
                                        ],
                                      ),
                                    ),
                                    if (_descriptionController.text.isNotEmpty)
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(top: 12.0),
                                        child: Text(
                                          _descriptionController.text,
                                          textAlign: TextAlign.center,
                                          style: FolioTypography.body(
                                            color: Colors.white70,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ),
                            if (_selectedStoryData != null)
                              Positioned(
                                left: 12,
                                bottom: 12,
                                right: 12,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      _selectedStoryData?['title'] ??
                                          l10n.untitled,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: FolioTypography.display(
                                          color: Colors.white, fontSize: 13.5),
                                    ),
                                    Text(
                                      '@${(widget.storyAuthorName ?? _selectedStoryData?['authorName'] ?? _selectedStoryData?['author'] ?? FirebaseAuth.instance.currentUser?.displayName ?? l10n.unknown).replaceAll(' ', '').toLowerCase()}',
                                      style: FolioTypography.mono(
                                          color: Colors.white70, fontSize: 10),
                                    ),
                                  ],
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 6),

            // 2. EDITOR STEPS SECTION
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: t.surfaceCard,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(FolioMetrics.outerRadius),
                ),
                border: Border(
                  top: BorderSide(
                      color: t.borderSubtle, width: FolioMetrics.hairline),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionTitle(
                      l10n.selectStoryOptional, Icons.book_rounded),
                  const SizedBox(height: 12),
                  if (_isLoadingStories)
                    const SearchResultSkeleton(count: 2)
                  else if (_userStories.isEmpty)
                    Text(
                      l10n.noStoryNeeded,
                      style: FolioTypography.body(
                          color: t.inkMuted, fontSize: 12.5),
                    )
                  else
                    SizedBox(
                      height: 44,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: _userStories.length,
                        itemBuilder: (context, index) {
                          final storyDoc = _userStories[index];
                          final data = storyDoc.data() as Map<String, dynamic>;
                          final title = data['title'] ?? l10n.untitled;
                          final isSelected = _selectedStoryId == storyDoc.id;

                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                if (isSelected) {
                                  _selectedStoryId = null;
                                  _selectedStoryData = null;
                                } else {
                                  _selectedStoryId = storyDoc.id;
                                  _selectedStoryData = data;
                                }
                              });
                            },
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              margin: const EdgeInsets.only(right: 10),
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 14),
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? t.contrastBlock
                                    : t.surfaceElevated,
                                borderRadius: BorderRadius.circular(
                                    FolioMetrics.midRadius - 2),
                                border: Border.all(
                                  color: isSelected
                                      ? t.contrastBlock
                                      : t.borderSubtle,
                                  width: FolioMetrics.hairline,
                                ),
                              ),
                              child: Text(
                                title,
                                style: FolioTypography.body(
                                  color: isSelected
                                      ? t.contrastInk
                                      : t.inkPrimary,
                                  fontWeight: isSelected
                                      ? FontWeight.w700
                                      : FontWeight.w500,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  const SizedBox(height: 24),
                  _buildSectionTitle(
                      l10n.descriptionIntroLabel, Icons.format_quote_rounded),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _teaserController,
                    onChanged: (_) => setState(() {}),
                    maxLines: 3,
                    minLines: 2,
                    maxLength: 150,
                    style:
                        FolioTypography.body(color: t.inkPrimary, fontSize: 15),
                    decoration: InputDecoration(
                      hintText: l10n.introHint,
                      hintStyle: FolioTypography.body(color: t.inkMuted),
                      filled: true,
                      fillColor: t.surfaceElevated,
                      border: OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(FolioMetrics.midRadius),
                        borderSide: BorderSide(
                            color: t.borderSubtle,
                            width: FolioMetrics.hairline),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(FolioMetrics.midRadius),
                        borderSide: BorderSide(
                            color: t.borderSubtle,
                            width: FolioMetrics.hairline),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(FolioMetrics.midRadius),
                        borderSide:
                            BorderSide(color: t.signalCoral, width: 1.4),
                      ),
                      contentPadding: const EdgeInsets.all(14),
                      counterStyle:
                          FolioTypography.mono(color: t.inkMuted, fontSize: 11),
                    ),
                  ),
                  const SizedBox(height: 14),
                  _buildSectionTitle(l10n.yourComment, Icons.comment_rounded),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _descriptionController,
                    onChanged: (_) => setState(() {}),
                    maxLines: 2,
                    maxLength: 80,
                    style:
                        FolioTypography.body(color: t.inkPrimary, fontSize: 14),
                    decoration: InputDecoration(
                      hintText: l10n.bioHint,
                      hintStyle: FolioTypography.body(color: t.inkMuted),
                      filled: true,
                      fillColor: t.surfaceElevated,
                      border: OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(FolioMetrics.midRadius),
                        borderSide: BorderSide(
                            color: t.borderSubtle,
                            width: FolioMetrics.hairline),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(FolioMetrics.midRadius),
                        borderSide: BorderSide(
                            color: t.borderSubtle,
                            width: FolioMetrics.hairline),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(FolioMetrics.midRadius),
                        borderSide:
                            BorderSide(color: t.signalCoral, width: 1.4),
                      ),
                      contentPadding: const EdgeInsets.all(14),
                      counterStyle:
                          FolioTypography.mono(color: t.inkMuted, fontSize: 11),
                    ),
                  ),
                  const SizedBox(height: 24),
                  _buildSectionTitle(
                      l10n.appearanceSettings, Icons.palette_rounded),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      GestureDetector(
                        onTap: _pickImage,
                        child: Container(
                          width: 52,
                          height: 52,
                          decoration: BoxDecoration(
                            color: t.surfaceElevated,
                            border: Border.all(
                              color: _selectedImage != null
                                  ? t.signalCoral
                                  : t.borderSubtle,
                              width: _selectedImage != null ? 1.8 : 1.0,
                            ),
                            borderRadius:
                                BorderRadius.circular(FolioMetrics.midRadius),
                          ),
                          child: Icon(
                            Icons.add_photo_alternate_outlined,
                            color: _selectedImage != null
                                ? t.signalCoral
                                : t.inkMuted,
                            size: 22,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Container(
                          width: 1, height: 38, color: t.borderSubtle),
                      const SizedBox(width: 12),
                      Expanded(
                        child: SizedBox(
                          height: 52,
                          child: Row(
                            children: [
                              for (int i = 0; i < _selectedColors.length; i++)
                                Padding(
                                  padding: const EdgeInsets.only(right: 10),
                                  child: GestureDetector(
                                    onTap: () => _showColorPalette(i),
                                    child: Stack(
                                      children: [
                                        Container(
                                          width: 52,
                                          height: 52,
                                          decoration: BoxDecoration(
                                            color:
                                                _hexToColor(_selectedColors[i]),
                                            borderRadius: BorderRadius.circular(
                                                FolioMetrics.midRadius),
                                            border: Border.all(
                                              color: t.borderSubtle,
                                              width: 1.5,
                                            ),
                                          ),
                                          child: const Icon(Icons.colorize,
                                              color: Colors.white, size: 16),
                                        ),
                                        if (_selectedColors.length > 2)
                                          Positioned(
                                            right: 2,
                                            top: 2,
                                            child: GestureDetector(
                                              onTap: () {
                                                setState(() {
                                                  _selectedColors.removeAt(i);
                                                });
                                              },
                                              child: Container(
                                                padding:
                                                    const EdgeInsets.all(2),
                                                decoration: BoxDecoration(
                                                  color: t.statusDanger,
                                                  shape: BoxShape.circle,
                                                ),
                                                child: const Icon(Icons.close,
                                                    color: Colors.white,
                                                    size: 10),
                                              ),
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                ),
                              if (_selectedColors.length < 3)
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      _selectedColors.add("#FFFFFF");
                                      _showColorPalette(
                                          _selectedColors.length - 1);
                                    });
                                  },
                                  child: Container(
                                    width: 52,
                                    height: 52,
                                    decoration: BoxDecoration(
                                      color: t.surfaceElevated,
                                      borderRadius: BorderRadius.circular(
                                          FolioMetrics.midRadius),
                                      border: Border.all(
                                        color: t.borderSubtle,
                                        width: FolioMetrics.hairline,
                                      ),
                                    ),
                                    child: Icon(Icons.add_rounded,
                                        color: t.inkMuted),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 22),
                  Text(
                    l10n.gradientPresets.toUpperCase(),
                    style: FolioTypography.mono(
                      fontSize: 10.5,
                      color: t.inkMuted,
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 44,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: _gradientPresets.length,
                      itemBuilder: (context, index) {
                        final preset = _gradientPresets[index];
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedImage = null;
                              _selectedColors = List.from(preset);
                            });
                          },
                          child: Container(
                            margin: const EdgeInsets.only(right: 10),
                            width: 60,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors:
                                    preset.map((c) => _hexToColor(c)).toList(),
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(
                                  FolioMetrics.midRadius - 2),
                              border: Border.all(
                                color: t.borderSubtle,
                                width: FolioMetrics.hairline,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 36),
                  SizedBox(height: MediaQuery.of(context).padding.bottom + 36),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, IconData icon) {
    final t = context.folio;
    return Row(
      children: [
        Icon(icon, size: 17, color: t.signalCoral),
        const SizedBox(width: 8),
        Text(
          title,
          style: FolioTypography.display(
            fontSize: 15,
            color: t.inkPrimary,
          ),
        ),
      ],
    );
  }

  void _showColorPalette(int slotIndex) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: t.surfaceCard,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
          side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
        ),
        title: Text(
          l10n.selectColor,
          style: FolioTypography.display(color: t.inkPrimary, fontSize: 18),
        ),
        content: SizedBox(
          width: double.maxFinite,
          child: GridView.builder(
            shrinkWrap: true,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 6,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
            ),
            itemCount: _paletteColors.length,
            itemBuilder: (context, index) {
              final colorHex = _paletteColors[index];
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedColors[slotIndex] = colorHex;
                    _selectedImage = null;
                  });
                  Navigator.pop(context);
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: _hexToColor(colorHex),
                    borderRadius:
                        BorderRadius.circular(FolioMetrics.innerRadius + 2),
                    border: Border.all(
                      color: t.borderSubtle,
                      width: FolioMetrics.hairline,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        actions: [
          FolioTactileButton(
            label: l10n.close,
            variant: FolioButtonVariant.tonalSurface,
            height: 38,
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }
}
