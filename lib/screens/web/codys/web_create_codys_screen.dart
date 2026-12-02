import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../models/story_teaser.dart';
import '../../../theme/app_theme.dart';
import '../../../utils/web_url_helper.dart';
import '../../../widgets/common/codex_cached_image.dart';

class WebCreateCodysScreen extends ConsumerStatefulWidget {
  final String storyId;
  final Map<String, dynamic> storyData;
  final String? initialText;
  final String? storyAuthorName;

  const WebCreateCodysScreen({
    super.key,
    required this.storyId,
    required this.storyData,
    this.initialText,
    this.storyAuthorName,
  });

  @override
  ConsumerState<WebCreateCodysScreen> createState() => _WebCreateCodysScreenState();
}

class _WebCreateCodysScreenState extends ConsumerState<WebCreateCodysScreen> {
  AppLocalizations get l10n => AppLocalizations.of(context)!;

  final TextEditingController _teaserController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final ImagePicker _picker = ImagePicker();

  Uint8List? _selectedImageBytes;
  List<String> _selectedColors = ["#1A2980", "#26D0CE"];
  bool _isUploading = false;

  // Story selection state
  String? _selectedStoryId;
  Map<String, dynamic>? _selectedStoryData;
  List<DocumentSnapshot> _userStories = [];
  bool _isLoadingStories = true;

  final List<List<String>> _gradientPresets = [
    ["#1A2980", "#26D0CE"], // Deep Ocean
    ["#833AB4", "#FD1D1D", "#FCB045"], // Sunset Glow
    ["#FF416C", "#FF4B2B"], // Crimson Flame
    ["#8E2DE2", "#4A00E0"], // Mystic Purple
    ["#11998E", "#38EF7D"], // Emerald Dream
    ["#0F2027", "#203A43", "#2C5364"], // Cyber Midnight
    ["#A18CD1", "#FBC2EB"], // Pastel Dream
    ["#F12711", "#F5AF19"], // Solar Flare
    ["#654EA3", "#EAAFC8"], // Twilight Sky
    ["#141E30", "#243B55"], // Dark Stellar
    ["#F857A6", "#FF5858"], // Neon Coral
    ["#000000", "#434343"], // Charcoal Onyx
  ];

  final List<String> _paletteColors = [
    "#1A2980", "#26D0CE", "#833AB4", "#FD1D1D", "#FCB045",
    "#FF416C", "#FF4B2B", "#8E2DE2", "#4A00E0", "#11998E",
    "#38EF7D", "#F12711", "#F5AF19", "#654EA3", "#EAAFC8",
    "#F857A6", "#FF5858", "#00C9FF", "#92FE9D", "#FFE000",
    "#799F0C", "#FFE53B", "#FF2525", "#21D4FD", "#B721FF",
    "#08AEEA", "#2AF598", "#000000", "#1E1E2E", "#FFFFFF",
  ];

  final List<String> _sampleQuotes = [
    '"O gece sokak lambaları hiç sönmedi. Ama karanlık her zamankinden daha keskindi."',
    '"Evrenin son kıyısında durduğumda, geriye dönüp bakacak hiçbir şey kalmamıştı."',
    '"Zaman bir yanılsamaydı; biz ise o yanılsamanın içinde kaybolmuş iki ruhtuk."',
    '"Bütün kapılar kapandığında, pencerelerden yıldızlar sızmaya başladı."',
    '"Gözlerini kapattığında duyduğun ses, aslında geçmişin sessiz çığlığıdır."',
  ];

  @override
  void initState() {
    super.initState();
    WebUrlHelper.setTitle("Cody's Oluştur - Codex");

    if (widget.initialText != null && widget.initialText!.isNotEmpty) {
      _teaserController.text = widget.initialText!;
    }

    if (widget.storyId != "pending" && widget.storyId.isNotEmpty) {
      _selectedStoryId = widget.storyId;
      _selectedStoryData = widget.storyData;
      _isLoadingStories = false;
    } else {
      _fetchUserStories();
    }
  }

  @override
  void dispose() {
    _teaserController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _fetchUserStories() async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        if (mounted) setState(() => _isLoadingStories = false);
        return;
      }

      final snapshot = await FirebaseFirestore.instance
          .collection('stories')
          .where('authorId', isEqualTo: user.uid)
          .where('isPublished', isEqualTo: true)
          .get();

      if (mounted) {
        setState(() {
          _userStories = snapshot.docs;
          if (_userStories.isNotEmpty && _selectedStoryId == null) {
            _selectedStoryId = _userStories.first.id;
            _selectedStoryData = _userStories.first.data() as Map<String, dynamic>;
          }
          _isLoadingStories = false;
        });
      }
    } catch (e) {
      debugPrint("Error fetching stories: $e");
      if (mounted) setState(() => _isLoadingStories = false);
    }
  }

  Future<void> _pickImage() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );
      if (image != null) {
        final bytes = await image.readAsBytes();
        setState(() {
          _selectedImageBytes = bytes;
        });
      }
    } catch (e) {
      debugPrint("Image pick error: $e");
    }
  }

  void _removeImage() {
    setState(() {
      _selectedImageBytes = null;
    });
  }

  void _applySampleQuote() {
    final nextQuote = (_sampleQuotes..shuffle()).first;
    setState(() {
      _teaserController.text = nextQuote;
    });
  }

  void _wrapWithQuotes() {
    final text = _teaserController.text.trim();
    if (text.isEmpty) return;
    if (text.startsWith('"') && text.endsWith('"')) return;
    setState(() {
      _teaserController.text = '"$text"';
    });
  }

  Future<void> _publishTeaser() async {
      final l10n = AppLocalizations.of(context)!;
    final text = _teaserController.text.trim();
    if (text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.lutfenBirAlintiVeya),
          backgroundColor: Colors.redAccent,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );
      return;
    }

    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.codysPaylasmakIcinGirisYapmalisiniz),
          backgroundColor: Colors.redAccent,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );
      return;
    }

    setState(() => _isUploading = true);

    try {
      String? backgroundImageUrl;

      if (_selectedImageBytes != null) {
        final storagePath = 'story_teasers_media/${_selectedStoryId ?? 'independent'}_${DateTime.now().millisecondsSinceEpoch}.jpg';
        final storageRef = FirebaseStorage.instance.ref().child(storagePath);
        await storageRef.putData(
          _selectedImageBytes!,
          SettableMetadata(contentType: 'image/jpeg'),
        );
        backgroundImageUrl = await storageRef.getDownloadURL();
      }

      final teaser = StoryTeaser(
        id: "",
        storyId: _selectedStoryId,
        authorId: user.uid,
        authorName: user.displayName ?? l10n.codexYazari,
        authorPic: user.photoURL,
        storyTitle: _selectedStoryData?['title'],
        storyAuthorName: widget.storyAuthorName ??
            _selectedStoryData?['authorName'] ??
            _selectedStoryData?['author'] ??
            user.displayName,
        teaserText: text,
        description: _descriptionController.text.trim().isEmpty
            ? null
            : _descriptionController.text.trim(),
        backgroundImageUrl: backgroundImageUrl,
        gradientColors: _selectedColors,
        likesCount: 0,
        viewsCount: 0,
        createdAt: DateTime.now(),
      );

      final docRef = await FirebaseFirestore.instance
          .collection('story_teasers')
          .add(teaser.toMap());

      if (mounted) {
        setState(() => _isUploading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.check_circle, color: Colors.greenAccent),
                const SizedBox(width: 8),
                Text(l10n.codysBasariylaYayinlandi),
              ],
            ),
            backgroundColor: const Color(0xFF1E1E2C),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        );
        Navigator.pop(context, docRef.id);
      }
    } catch (e) {
      debugPrint("Error publishing teaser: $e");
      if (mounted) {
        setState(() => _isUploading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.error(e.toString())),
            backgroundColor: Colors.redAccent,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        );
      }
    }
  }

  Color _hexToColor(String hex) {
    try {
      final clean = hex.replaceAll('#', '');
      return Color(int.parse('0xFF$clean'));
    } catch (_) {
      return const Color(0xFF1A2980);
    }
  }

  List<Color> _parsedGradientColors() {
    final list = _selectedColors.map((hex) => _hexToColor(hex)).toList();
    if (list.isEmpty) return [const Color(0xFF1A2980), const Color(0xFF26D0CE)];
    if (list.length == 1) return [list.first, list.first];
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final bool isWideScreen = size.width >= 1000;
    final colors = _parsedGradientColors();
    final tokens = CodexTokens.of(context);

    return Scaffold(
      backgroundColor: tokens.bgCanvas,
      body: Stack(
        children: [
          // 1. Ambient Glow Canvas
          Positioned.fill(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 400),
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: isWideScreen ? const Alignment(0.4, -0.2) : Alignment.center,
                  radius: 1.4,
                  colors: [
                    colors.first.withValues(alpha: 0.14),
                    tokens.bgCanvas,
                  ],
                ),
              ),
            ),
          ),

          // 2. Top Header Bar
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: _buildTopBar(),
          ),

          // 3. Main Workspace (Dual-Column Studio on Desktop)
          Positioned.fill(
            top: 64,
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1380),
                child: isWideScreen
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Left Panel: Form & Customization Studio
                          Expanded(
                            flex: 58,
                            child: SingleChildScrollView(
                              padding: const EdgeInsets.fromLTRB(36, 24, 24, 48),
                              child: _buildStudioForm(colors),
                            ),
                          ),

                          // Divider
                          Container(
                            width: 1,
                            margin: const EdgeInsets.symmetric(vertical: 24),
                            color: tokens.borderSubtle,
                          ),

                          // Right Panel: Real-Time Live Preview Stage
                          Expanded(
                            flex: 42,
                            child: Padding(
                              padding: const EdgeInsets.fromLTRB(24, 24, 36, 48),
                              child: _buildLivePreviewStage(colors),
                            ),
                          ),
                        ],
                      )
                    : SingleChildScrollView(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          children: [
                            _buildLivePreviewStage(colors),
                            const SizedBox(height: 32),
                            _buildStudioForm(colors),
                          ],
                        ),
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopBar() {
    final l10n = AppLocalizations.of(context)!;
    final tokens = CodexTokens.of(context);
    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 28),
      decoration: BoxDecoration(
        color: tokens.surfaceCard.withValues(alpha: 0.94),
        border: Border(
          bottom: BorderSide(color: tokens.borderSubtle),
        ),
      ),
      child: Row(
        children: [
          // Cody's Studio Badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF833AB4), Color(0xFFFD1D1D), Color(0xFFFCB045)],
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.auto_awesome_rounded, color: Colors.white, size: 14),
                const SizedBox(width: 5),
                Text(
                  l10n.codysStudyo,
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.0,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 14),
          Text(
            l10n.yeniCodysTeaserOlustur,
            style: GoogleFonts.outfit(
              color: tokens.textPrimary,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Spacer(),

          // Cancel / Close
          TextButton.icon(
            onPressed: () => Navigator.pop(context),
            icon: Icon(Icons.close_rounded, color: tokens.textSecondary, size: 18),
            label: Text(l10n.vazgec, style: GoogleFonts.outfit(color: tokens.textSecondary, fontSize: 13),
            ),
          ),
          const SizedBox(width: 14),

          // Primary Publish Button
          ElevatedButton.icon(
            onPressed: _isUploading ? null : _publishTeaser,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF6B00),
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            icon: _isUploading
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                  )
                : const Icon(Icons.rocket_launch_rounded, size: 16),
            label: Text(
              _isUploading ? l10n.yayinlaniyor : l10n.codysYayinla,
              style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStudioForm(List<Color> colors) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Step 1: Story Selection
        _buildSectionHeader(
          icon: Icons.menu_book_rounded,
          title: l10n.hikayeBaglantisiIstegeBagli,
          subtitle: l10n.hikayeBaglantisiSubtitle,
        ),
        const SizedBox(height: 12),
        _buildStorySelector(),
        const SizedBox(height: 32),

        // Step 2: Teaser Text & Quotes
        _buildSectionHeader(
          icon: Icons.format_quote_rounded,
          title: l10n.alintiTeaserMetni,
          subtitle: l10n.okuyucularinDikkatiniCekecekVurucuBirCumle,
        ),
        const SizedBox(height: 12),
        _buildTeaserTextField(),
        const SizedBox(height: 32),

        // Step 3: Author Note
        _buildSectionHeader(
          icon: Icons.edit_note_rounded,
          title: l10n.yazarNotuAciklama,
          subtitle: l10n.kisaBirAltNotVeyaBaglam,
        ),
        const SizedBox(height: 12),
        _buildDescriptionTextField(),
        const SizedBox(height: 32),

        // Step 4: Background Image & Gradient Palette
        _buildSectionHeader(
          icon: Icons.palette_rounded,
          title: l10n.gorselDegradeTasarimi,
          subtitle: l10n.ozelBirArkaPlanFotografiYukleyin,
        ),
        const SizedBox(height: 16),
        _buildAppearanceCustomizer(colors),
        const SizedBox(height: 40),

        // Publish Button at Bottom of Form
        SizedBox(
          width: double.infinity,
          height: 48,
          child: ElevatedButton.icon(
            onPressed: _isUploading ? null : _publishTeaser,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF6B00),
              foregroundColor: Colors.white,
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            ),
            icon: _isUploading
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                  )
                : const Icon(Icons.rocket_launch_rounded, size: 18),
            label: Text(
              _isUploading ? l10n.yayinlaniyor : l10n.codysTeaseriniKesfetteYayinla,
              style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 14),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSectionHeader({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    final tokens = CodexTokens.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.orange.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.orange.withValues(alpha: 0.2)),
          ),
          child: Icon(icon, color: Colors.orangeAccent, size: 18),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.outfit(
                  color: tokens.textPrimary,
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: GoogleFonts.outfit(
                  color: tokens.textSecondary,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStorySelector() {
    final tokens = CodexTokens.of(context);
    if (_isLoadingStories) {
      return Container(
        height: 52,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: tokens.surfaceCard,
          borderRadius: BorderRadius.circular(14),
        ),
        child: const SizedBox(
          width: 20,
          height: 20,
          child: CircularProgressIndicator(strokeWidth: 2, color: Colors.orangeAccent),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              // Independent Teaser Chip
              GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedStoryId = null;
                    _selectedStoryData = null;
                  });
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  margin: const EdgeInsets.only(right: 10),
                  decoration: BoxDecoration(
                    color: _selectedStoryId == null
                        ? Colors.orange.withValues(alpha: 0.2)
                        : tokens.surfaceCard,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: _selectedStoryId == null
                          ? Colors.orangeAccent
                          : tokens.borderSubtle,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.auto_awesome_rounded,
                        size: 14,
                        color: _selectedStoryId == null ? Colors.orangeAccent : tokens.textSecondary,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        l10n.bagimsizCodys,
                        style: GoogleFonts.outfit(
                          color: _selectedStoryId == null ? tokens.textPrimary : tokens.textSecondary,
                          fontSize: 13,
                          fontWeight: _selectedStoryId == null ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // User's published stories
              ..._userStories.map((doc) {
                final data = doc.data() as Map<String, dynamic>;
                final title = data['title'] ?? l10n.isimsizHikaye;
                final isSelected = _selectedStoryId == doc.id;

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedStoryId = doc.id;
                      _selectedStoryData = data;
                    });
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    margin: const EdgeInsets.only(right: 10),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? Colors.orange.withValues(alpha: 0.2)
                          : tokens.surfaceCard,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isSelected ? Colors.orangeAccent : tokens.borderSubtle,
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.book_rounded,
                          size: 14,
                          color: isSelected ? Colors.orangeAccent : tokens.textSecondary,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          title,
                          style: GoogleFonts.outfit(
                            color: isSelected ? Colors.white : Colors.white70,
                            fontSize: 13,
                            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
        if (_userStories.isEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              l10n.yayinlanmisHikayeYokBagimsiz,
              style: GoogleFonts.outfit(color: Colors.white38, fontSize: 12),
            ),
          ),
      ],
    );
  }

  Widget _buildTeaserTextField() {
    final l10n = AppLocalizations.of(context)!;
    final tokens = CodexTokens.of(context);
    return Container(
      decoration: BoxDecoration(
        color: tokens.surfaceCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: tokens.borderSubtle),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: _teaserController,
            onChanged: (_) => setState(() {}),
            maxLines: 4,
            minLines: 3,
            maxLength: 180,
            style: GoogleFonts.playfairDisplay(
              color: tokens.textPrimary,
              fontSize: 16,
              height: 1.5,
              fontWeight: FontWeight.w600,
            ),
            decoration: InputDecoration(
              hintText: '"O gece sokak lambaları hiç sönmedi. Ama karanlık her zamankinden daha keskindi..."',
              hintStyle: GoogleFonts.playfairDisplay(
                color: tokens.textMuted,
                fontSize: 15,
                fontStyle: FontStyle.italic,
              ),
              border: InputBorder.none,
              contentPadding: EdgeInsets.zero,
              counterStyle: GoogleFonts.outfit(color: tokens.textMuted, fontSize: 11),
            ),
          ),
          Divider(color: tokens.borderSubtle),
          Row(
            children: [
              // Quote Wrap Helper
              TextButton.icon(
                onPressed: _wrapWithQuotes,
                style: TextButton.styleFrom(
                  foregroundColor: tokens.textSecondary,
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                ),
                icon: const Icon(Icons.format_quote_rounded, size: 15, color: Colors.orangeAccent),
                label: Text(l10n.tirnakIcineAl, style: GoogleFonts.outfit(fontSize: 12)),
              ),
              const SizedBox(width: 8),

              // Random Sample Quote Helper
              TextButton.icon(
                onPressed: _applySampleQuote,
                style: TextButton.styleFrom(
                  foregroundColor: tokens.textSecondary,
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                ),
                icon: const Icon(Icons.shuffle_rounded, size: 15, color: Colors.cyanAccent),
                label: Text(l10n.ornekAlintiEkle, style: GoogleFonts.outfit(fontSize: 12)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDescriptionTextField() {
    final l10n = AppLocalizations.of(context)!;
    final tokens = CodexTokens.of(context);
    return Container(
      decoration: BoxDecoration(
        color: tokens.surfaceCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: tokens.borderSubtle),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: TextField(
        controller: _descriptionController,
        onChanged: (_) => setState(() {}),
        maxLines: 2,
        maxLength: 80,
        style: GoogleFonts.outfit(color: tokens.textPrimary, fontSize: 13),
        decoration: InputDecoration(
          hintText: l10n.ornBolum4tenDiyalog,
          hintStyle: GoogleFonts.outfit(color: tokens.textMuted, fontSize: 13),
          border: InputBorder.none,
          counterStyle: GoogleFonts.outfit(color: tokens.textMuted, fontSize: 11),
        ),
      ),
    );
  }

  Widget _buildAppearanceCustomizer(List<Color> colors) {
    final l10n = AppLocalizations.of(context)!;
    final tokens = CodexTokens.of(context);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: tokens.surfaceCard,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: tokens.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Background Image Slot & Gradient Slots Row
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Image Upload Slot
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.fotograf, style: GoogleFonts.outfit(color: tokens.textSecondary, fontSize: 12, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  GestureDetector(
                    onTap: _pickImage,
                    child: Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.05),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: _selectedImageBytes != null
                              ? Colors.orangeAccent
                              : Colors.white.withValues(alpha: 0.12),
                          width: _selectedImageBytes != null ? 2 : 1,
                        ),
                        image: _selectedImageBytes != null
                            ? DecorationImage(
                                image: MemoryImage(_selectedImageBytes!),
                                fit: BoxFit.cover,
                              )
                            : null,
                      ),
                      child: _selectedImageBytes == null
                          ? Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.add_photo_alternate_rounded, color: Colors.white60, size: 24),
                                const SizedBox(height: 4),
                                Text(l10n.yukle, style: const TextStyle(color: Colors.white60, fontSize: 10),
                                ),
                              ],
                            )
                          : null,
                    ),
                  ),
                  if (_selectedImageBytes != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: GestureDetector(
                        onTap: _removeImage,
                        child: Text(l10n.kaldir, style: GoogleFonts.outfit(color: Colors.redAccent, fontSize: 11),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(width: 20),

              Container(
                width: 1,
                height: 90,
                color: Colors.white.withValues(alpha: 0.08),
              ),
              const SizedBox(width: 20),

              // 2. Custom Gradient Color Stops
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Degrade Renkleri (${_selectedColors.length} Renk)",
                      style: GoogleFonts.outfit(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        for (int i = 0; i < _selectedColors.length; i++)
                          Padding(
                            padding: const EdgeInsets.only(right: 10),
                            child: GestureDetector(
                              onTap: () => _openColorPalette(i),
                              child: Stack(
                                children: [
                                  Container(
                                    width: 48,
                                    height: 48,
                                    decoration: BoxDecoration(
                                      color: _hexToColor(_selectedColors[i]),
                                      shape: BoxShape.circle,
                                      border: Border.all(color: Colors.white, width: 2),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withValues(alpha: 0.3),
                                          blurRadius: 6,
                                        ),
                                      ],
                                    ),
                                    child: const Icon(Icons.colorize_rounded, color: Colors.white, size: 16),
                                  ),
                                  if (_selectedColors.length > 2)
                                    Positioned(
                                      right: 0,
                                      top: 0,
                                      child: GestureDetector(
                                        onTap: () {
                                          setState(() => _selectedColors.removeAt(i));
                                        },
                                        child: Container(
                                          padding: const EdgeInsets.all(2),
                                          decoration: const BoxDecoration(
                                            color: Colors.red,
                                            shape: BoxShape.circle,
                                          ),
                                          child: const Icon(Icons.close, color: Colors.white, size: 10),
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
                                _selectedColors.add("#FD1D1D");
                                _openColorPalette(_selectedColors.length - 1);
                              });
                            },
                            child: Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.05),
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
                              ),
                              child: const Icon(Icons.add_rounded, color: Colors.white70, size: 20),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const Divider(color: Colors.white10),
          const SizedBox(height: 16),

          // Preset Gradients Rail
          Text(l10n.hazirDegradeTemalari, style: GoogleFonts.outfit(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 46,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _gradientPresets.length,
              itemBuilder: (context, index) {
                final preset = _gradientPresets[index];
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedImageBytes = null;
                      _selectedColors = List.from(preset);
                    });
                  },
                  child: Container(
                    width: 64,
                    margin: const EdgeInsets.only(right: 10),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: preset.map((c) => _hexToColor(c)).toList(),
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLivePreviewStage(List<Color> colors) {
      final l10n = AppLocalizations.of(context)!;
    final user = FirebaseAuth.instance.currentUser;
    final String teaserText = _teaserController.text.trim().isEmpty
        ? '"O gece sokak lambaları hiç sönmedi. Ama karanlık her zamankinden daha keskindi..."'
        : _teaserController.text.trim();
    final String? description = _descriptionController.text.trim().isEmpty
        ? null
        : _descriptionController.text.trim();
    final String storyTitle = _selectedStoryData?['title'] ??
        (_selectedStoryId == null ? "Bağımsız Cody's" : "İsimsiz Hikaye");

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Live Preview Badge
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.06),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: Colors.greenAccent,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text(l10n.livePreview, style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.0,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),

        // 9:16 Cinematic Card Mockup
        Center(
          child: Container(
            width: 320,
            height: 520,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: Colors.white.withValues(alpha: 0.2), width: 1.5),
              boxShadow: [
                BoxShadow(
                  color: colors.first.withValues(alpha: 0.35),
                  blurRadius: 36,
                  offset: const Offset(0, 12),
                ),
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.8),
                  blurRadius: 24,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  // 1. Image or Gradient Background
                  if (_selectedImageBytes != null)
                    Image.memory(_selectedImageBytes!, fit: BoxFit.cover)
                  else
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: colors,
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                    ),

                  // 2. Cinematic Gradient Scrim
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.black.withValues(alpha: 0.4),
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.7),
                          Colors.black.withValues(alpha: 0.95),
                        ],
                        stops: const [0.0, 0.3, 0.7, 1.0],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),

                  // 3. Center Quote Text
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 22),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "❝",
                            style: GoogleFonts.playfairDisplay(
                              color: Colors.orangeAccent.withValues(alpha: 0.8),
                              fontSize: 36,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            teaserText,
                            textAlign: TextAlign.center,
                            style: GoogleFonts.playfairDisplay(
                              color: Colors.white,
                              fontSize: 16,
                              height: 1.45,
                              fontWeight: FontWeight.w600,
                              fontStyle: FontStyle.italic,
                              shadows: [
                                Shadow(
                                  color: Colors.black.withValues(alpha: 0.8),
                                  blurRadius: 14,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                          ),
                          if (description != null) ...[
                            const SizedBox(height: 10),
                            Text(
                              description,
                              textAlign: TextAlign.center,
                              style: GoogleFonts.outfit(
                                color: Colors.white70,
                                fontSize: 11,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ],
                          const SizedBox(height: 6),
                          Text(
                            "❞",
                            style: GoogleFonts.playfairDisplay(
                              color: Colors.orangeAccent.withValues(alpha: 0.8),
                              fontSize: 36,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // 4. Bottom Info Overlay
                  Positioned(
                    left: 16,
                    right: 16,
                    bottom: 16,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          children: [
                            CodexAvatar(
                              imageUrl: user?.photoURL,
                              name: user?.displayName ?? l10n.codexYazari,
                              radius: 16,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    user?.displayName ?? l10n.codexYazari,
                                    style: GoogleFonts.outfit(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12,
                                    ),
                                  ),
                                  Text(
                                    storyTitle,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.outfit(
                                      color: Colors.white70,
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),

                        // Fake Read Button CTA
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 9),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.menu_book_rounded, color: Colors.deepOrange, size: 14),
                              const SizedBox(width: 6),
                              Text(
                                "Hikayeyi Oku",
                                style: GoogleFonts.outfit(
                                  color: Colors.black87,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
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
      ],
    );
  }

  void _openColorPalette(int slotIndex) {
    final l10n = AppLocalizations.of(context)!;
    final tokens = CodexTokens.of(context);
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: tokens.surfaceCard,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: tokens.borderSubtle),
        ),
        title: Text(
          l10n.degradeRengiSecin,
          style: GoogleFonts.outfit(color: tokens.textPrimary, fontWeight: FontWeight.bold, fontSize: 16),
        ),
        content: SizedBox(
          width: 340,
          child: GridView.builder(
            shrinkWrap: true,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 6,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
            ),
            itemCount: _paletteColors.length,
            itemBuilder: (context, index) {
              final colorHex = _paletteColors[index];
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedColors[slotIndex] = colorHex;
                    _selectedImageBytes = null;
                  });
                  Navigator.pop(context);
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: _hexToColor(colorHex),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white.withValues(alpha: 0.2), width: 1.5),
                  ),
                ),
              );
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.focusModeClose, style: GoogleFonts.outfit(color: Colors.white70)),
          ),
        ],
      ),
    );
  }
}
