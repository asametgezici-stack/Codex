import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/services/match_service.dart';
import 'package:codex_app/services/storage_service.dart';
import 'package:codex_app/widgets/match/user_card_widget.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:codex_app/utils/category_helper.dart';

class EditMatchProfileScreen extends StatefulWidget {
  const EditMatchProfileScreen({super.key});

  @override
  State<EditMatchProfileScreen> createState() => _EditMatchProfileScreenState();
}

class _EditMatchProfileScreenState extends State<EditMatchProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  // Data State
  List<dynamic> _photos = List.generate(6, (_) => null);
  final TextEditingController _readCountController = TextEditingController();
  final TextEditingController _favBookController = TextEditingController();
  final TextEditingController _bioController = TextEditingController();
  final List<TextEditingController> _topBooksControllers = [];
  final List<String> _selectedGenres = [];

  final List<String> _availableGenres = CategoryHelper.allCategories;

  @override
  void initState() {
    super.initState();
    _topBooksControllers.add(TextEditingController());
    _loadExistingProfile();
  }

  @override
  void dispose() {
    _readCountController.dispose();
    _favBookController.dispose();
    _bioController.dispose();
    for (final c in _topBooksControllers) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _loadExistingProfile() async {
    setState(() => _isLoading = true);
    try {
      final profile = await MatchService().getCurrentUserProfile();
      if (profile != null && profile['matchProfile'] != null) {
        final mp = profile['matchProfile'];
        setState(() {
          _readCountController.text = (mp['readCount'] ?? 0).toString();
          _favBookController.text = mp['favoriteBook'] ?? "";
          _bioController.text = mp['bio'] ?? "";

          if (mp['topBooks'] != null) {
            _topBooksControllers.clear();
            for (var book in mp['topBooks']) {
              _topBooksControllers
                  .add(TextEditingController(text: book.toString()));
            }
            if (_topBooksControllers.isEmpty) _addTopBookField();
          }

          if (mp['photos'] != null) {
            final List<String> urls = List<String>.from(mp['photos']);
            for (int i = 0; i < urls.length && i < 6; i++) {
              _photos[i] = urls[i];
            }
          }

          if (mp['genres'] != null) {
            _selectedGenres.addAll(List<String>.from(mp['genres']));
          }

          // Note: Photos are URLs in DB, we'd need a way to show URLs and Files together.
          // For now, let's keep it simple or implement a Hybrid Image Widget.
        });
      }
    } catch (e) {
      debugPrint("Profil yükleme hatası: $e");
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _addTopBookField() {
    if (_topBooksControllers.length < 10) {
      setState(() {
        _topBooksControllers.add(TextEditingController());
      });
    }
  }

  Future<void> _pickImage(int index) async {
    final picker = ImagePicker();
    final pickedFile =
        await picker.pickImage(source: ImageSource.gallery, imageQuality: 70);
    if (pickedFile != null) {
      setState(() {
        _photos[index] = File(pickedFile.path);
      });
    }
  }

  void _toggleGenre(String genre) {
    setState(() {
      if (_selectedGenres.contains(genre)) {
        _selectedGenres.remove(genre);
      } else {
        if (_selectedGenres.length < 5) {
          _selectedGenres.add(genre);
        }
      }
    });
  }

  Future<void> _saveProfile() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      try {
        final userId = FirebaseAuth.instance.currentUser!.uid;
        List<String> photoUrls = [];

        // Upload only new local files, keep existing URLs
        for (var photo in _photos) {
          if (photo is File) {
            String url = await StorageService().uploadMatchPhoto(photo, userId);
            photoUrls.add(url);
          } else if (photo is String) {
            photoUrls.add(photo);
          }
        }

        Map<String, dynamic> profileData = {
          'photos': photoUrls,
          'readCount': int.tryParse(_readCountController.text) ?? 0,
          'favoriteBook': _favBookController.text,
          'topBooks': _topBooksControllers
              .map((c) => c.text)
              .where((t) => t.isNotEmpty)
              .toList(),
          'genres': _selectedGenres,
          'bio': _bioController.text,
          'isSetup': true,
          'updatedAt': FieldValue.serverTimestamp(),
        };

        await MatchService().updateMatchProfile(profileData);

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(AppLocalizations.of(context)!.profileUpdated),
              backgroundColor: Colors.green,
            ),
          );
          Navigator.pop(context);
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(AppLocalizations.of(context)!.error(e.toString()))));
        }
      } finally {
        if (mounted) setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF9E5), // Warm Cream/Bone
      body: Stack(
        children: [
          // Background Glows (Softened for light mode)
          Positioned(
            top: -100,
            right: -100,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.orange.withValues(alpha: 0.1),
              ),
            ),
          ),

          CustomScrollView(
            slivers: [
              _buildAppBar(),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildSectionTitle(
                            AppLocalizations.of(context)!.photosMax5),
                        const SizedBox(height: 15),
                        _buildPhotoGrid(),
                        const SizedBox(height: 30),

                        _buildSectionTitle(
                            AppLocalizations.of(context)!.matchBio),
                        const SizedBox(height: 12),
                        _buildGlassInput(
                          controller: _bioController,
                          hint: AppLocalizations.of(context)!.matchBioHint,
                          maxLines: 4,
                        ),

                        const SizedBox(height: 30),
                        _buildSectionTitle(
                            AppLocalizations.of(context)!.readingStats),
                        const SizedBox(height: 15),
                        Row(
                          children: [
                            Expanded(
                              child: _buildGlassInput(
                                controller: _readCountController,
                                label: AppLocalizations.of(context)!
                                    .booksReadCount,
                                icon: Icons.menu_book_rounded,
                                keyboardType: TextInputType.number,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 15),
                        _buildGlassInput(
                          controller: _favBookController,
                          label: AppLocalizations.of(context)!.favoriteBook,
                          icon: Icons.favorite_rounded,
                        ),

                        const SizedBox(height: 30),
                        _buildSectionTitle(
                            AppLocalizations.of(context)!.top10Books),
                        const SizedBox(height: 15),
                        _buildTopBooksList(),

                        const SizedBox(height: 30),
                        _buildSectionTitle(
                            AppLocalizations.of(context)!.favGenresMax5),
                        const SizedBox(height: 15),
                        _buildGenrePicker(),

                        const SizedBox(height: 100), // Bottom padding for FAB
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),

          if (_isLoading)
            Container(
              color: Colors.black54,
              child: const Center(
                  child: CircularProgressIndicator(color: Colors.orange)),
            ),

          _buildSaveButton(),
        ],
      ),
    );
  }

  Widget _buildAppBar() {
    return SliverAppBar(
      expandedHeight: 120,
      backgroundColor: Colors.transparent,
      elevation: 0,
      pinned: true,
      flexibleSpace: FlexibleSpaceBar(
        title: Text(
          AppLocalizations.of(context)!.editMatchProfile,
          style: GoogleFonts.outfit(
              fontWeight: FontWeight.bold, color: Colors.black87),
        ),
        centerTitle: false,
        titlePadding: const EdgeInsets.only(left: 20, bottom: 16),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 12),
          child: IconButton(
            onPressed: _showPreview,
            icon: const Icon(Icons.remove_red_eye_rounded,
                color: Colors.black54),
          ),
        )
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title.toUpperCase(),
      style: GoogleFonts.outfit(
        fontSize: 13,
        fontWeight: FontWeight.w800,
        color: Colors.black54,
        letterSpacing: 1.2,
      ),
    );
  }

  Widget _buildPhotoGrid() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.8,
      ),
      itemCount: 6,
      itemBuilder: (context, index) {
        final photo = _photos[index];
        return GestureDetector(
          onTap: () => _pickImage(index),
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0xFFFEFBF0), // Parchment
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.orange.withValues(alpha: 0.2)),
              image: photo != null
                  ? DecorationImage(
                      image: (photo is File
                          ? FileImage(photo)
                          : NetworkImage(photo)) as ImageProvider,
                      fit: BoxFit.cover)
                  : null,
            ),
            child: photo == null
                ? Center(
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
                          color: Color(0xFF6C63FF), shape: BoxShape.circle),
                      child: const Icon(Icons.add_rounded,
                          color: Colors.white, size: 20),
                    ),
                  )
                : Align(
                    alignment: Alignment.bottomRight,
                    child: Container(
                      margin: const EdgeInsets.all(8),
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                          color: Colors.redAccent, shape: BoxShape.circle),
                      child: const Icon(Icons.close_rounded,
                          color: Colors.white, size: 14),
                    ),
                  ),
          ),
        );
      },
    );
  }

  Widget _buildGlassInput({
    required TextEditingController controller,
    String? label,
    String? hint,
    IconData? icon,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFEFBF0), // Parchment
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.orange.withValues(alpha: 0.1)),
      ),
      child: TextField(
        controller: controller,
        maxLines: maxLines,
        keyboardType: keyboardType,
        style: GoogleFonts.outfit(color: Colors.black87),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: GoogleFonts.outfit(color: Colors.black45),
          hintText: hint,
          hintStyle: GoogleFonts.outfit(color: Colors.black26),
          prefixIcon:
              icon != null ? Icon(icon, color: Colors.orange, size: 20) : null,
          border: InputBorder.none,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ),
    );
  }

  Widget _buildTopBooksList() {
    return Column(
      children: [
        ..._topBooksControllers.asMap().entries.map((entry) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: _buildGlassInput(
              controller: entry.value,
              hint:
                  "${entry.key + 1}. ${AppLocalizations.of(context)!.bookLabel}",
            ),
          );
        }),
        if (_topBooksControllers.length < 10)
          TextButton.icon(
            onPressed: _addTopBookField,
            icon: const Icon(Icons.add_rounded, size: 20),
            label: Text(AppLocalizations.of(context)!.addBook, style: GoogleFonts.outfit()),
            style:
                TextButton.styleFrom(foregroundColor: Colors.orange),
          ),
      ],
    );
  }

  Widget _buildGenrePicker() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: _availableGenres.map((genre) {
        final isSelected = _selectedGenres.contains(genre);
        return GestureDetector(
          onTap: () => _toggleGenre(genre),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: isSelected
                  ? Colors.orange
                  : Colors.orange.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                  color: isSelected ? Colors.transparent : Colors.orange.withValues(alpha: 0.2)),
            ),
            child: Text(
              _getLocalizedGenre(genre),
              style: GoogleFonts.outfit(
                color: isSelected ? Colors.white : Colors.orange[800],
                fontSize: 14,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  String _getLocalizedGenre(String genre) {
    return CategoryHelper.getTranslatedCategory(context, genre);
  }

  Widget _buildSaveButton() {
    return Positioned(
      bottom: 30,
      left: 20,
      right: 20,
      child: Container(
        height: 60,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          gradient: const LinearGradient(
            colors: [Color(0xFFFF6B6B), Color(0xFFFF8E53)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.orange.withValues(alpha: 0.4),
              blurRadius: 20,
              offset: const Offset(0, 10),
            )
          ],
        ),
        child: ElevatedButton(
          onPressed: _saveProfile,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
          ),
          child: Text(
            AppLocalizations.of(context)!.save.toUpperCase(),
            style: GoogleFonts.outfit(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  void _showPreview() {
    final user = FirebaseAuth.instance.currentUser;

    // Construct mock user object for preview
    Map<String, dynamic> previewUser = {
      'name': user?.displayName ?? AppLocalizations.of(context)!.profileDefaultName,
      'image': user?.photoURL, // Fallback profile pic
      'birthDate': DateTime.now()
          .subtract(const Duration(days: 365 * 25))
          .toIso8601String(), // Mock age ~25
      'distance': "0.5",
      'matchScore': 100,
      'matchReason': AppLocalizations.of(context)!.matchProfilePreviewReason,
      'matchProfile': {
        'photos': _photos.where((p) => p != null).toList(),
        'readCount': int.tryParse(_readCountController.text) ?? 0,
        'favoriteBook': _favBookController.text,
        'topBooks': _topBooksControllers
            .map((c) => c.text)
            .where((t) => t.isNotEmpty)
            .toList(),
        'genres': _selectedGenres,
        'bio': _bioController.text,
      }
    };

    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: "Preview",
      barrierColor: Colors.black87,
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (context, anim1, anim2) {
        return Scaffold(
          backgroundColor: Colors.transparent,
          body: Stack(
            children: [
              GestureDetector(
                onVerticalDragEnd: (details) {
                  if (details.primaryVelocity! > 500) {
                    Navigator.pop(context);
                  }
                },
                child: Center(
                  child: Container(
                    width: MediaQuery.of(context).size.width * 0.9,
                    height: MediaQuery.of(context).size.height * 0.75,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(32),
                      boxShadow: [
                        BoxShadow(
                            color: Colors.black.withValues(alpha: 0.5),
                            blurRadius: 30)
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(32),
                      child: UserCardWidget(user: previewUser),
                    ),
                  ),
                ),
              ),
              Positioned(
                top: MediaQuery.of(context).padding.top + 10,
                left: 20,
                child: Material(
                  color: Colors.black38,
                  borderRadius: BorderRadius.circular(50),
                  child: IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back_rounded,
                        color: Colors.white, size: 28),
                  ),
                ),
              ),
              Positioned(
                top: MediaQuery.of(context).padding.top + 10,
                right: 20,
                child: Material(
                  color: Colors.black38,
                  borderRadius: BorderRadius.circular(50),
                  child: IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close_rounded,
                        color: Colors.white, size: 28),
                  ),
                ),
              ),
            ],
          ),
        );
      },
      transitionBuilder: (context, anim1, anim2, child) {
        return FadeTransition(
          opacity: anim1,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.9, end: 1.0).animate(anim1),
            child: child,
          ),
        );
      },
    );
  }
}
