import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/global_data.dart';

import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../utils/category_helper.dart';

import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class EditProfileScreen extends StatefulWidget {
  final String currentName;
  final String currentBio;
  final String currentTitle;
  final List<String> currentGenres;
  final String currentLocation;
  final String currentBirthDate;
  final String currentWritingStyle;
  final String currentInstagram;
  final String currentTwitter;
  final String currentTiktok;
  final String currentProfilePicUrl;
  final String currentCoverPicUrl;
  final String? currentCustomUrl;
  final String? currentCustomUrlTitle;
  final String? currentChannelDisplayName;
  final DateTime? usernameLastChangedAt;
  final String? reservedUsername;

  const EditProfileScreen({
    super.key,
    required this.currentName,
    required this.currentBio,
    required this.currentTitle,
    required this.currentGenres,
    required this.currentLocation,
    required this.currentBirthDate,
    required this.currentWritingStyle,
    required this.currentInstagram,
    required this.currentTwitter,
    required this.currentTiktok,
    required this.currentProfilePicUrl,
    required this.currentCoverPicUrl,
    this.currentCustomUrl,
    this.currentCustomUrlTitle,
    this.currentChannelDisplayName,
    this.usernameLastChangedAt,
    this.reservedUsername,
  });

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  AppLocalizations get l10n => AppLocalizations.of(context)!;

  late TextEditingController _nameController;
  late TextEditingController _bioController;
  late TextEditingController _titleController;
  late TextEditingController _locationController;
  late TextEditingController _birthDateController;
  late TextEditingController _styleController;
  late TextEditingController _instagramController;
  late TextEditingController _twitterController;
  late TextEditingController _tiktokController;
  late TextEditingController _customUrlController;
  late TextEditingController _customUrlTitleController;
  late TextEditingController _channelDisplayNameController;

  late List<String> _selectedGenres;
  dynamic _selectedProfileImage; // Can be File or XFile
  dynamic _selectedCoverImage; // Can be File or XFile

  final ImagePicker _picker = ImagePicker();

  bool _isUploading = false;
  bool _isPickingImage = false;

  bool _isGettingLocation = false;
  Position? _currentPosition;

  bool get isDark => Theme.of(context).brightness == Brightness.dark;

  // Cooldown Logic
  bool get _isUsernameCooldownActive {
    if (widget.usernameLastChangedAt == null) return false;
    final now = DateTime.now();
    final difference = now.difference(widget.usernameLastChangedAt!);
    return difference.inDays < 14;
  }

  int get _remainingCooldownDays {
    if (widget.usernameLastChangedAt == null) return 0;
    final cooldownEnd =
        widget.usernameLastChangedAt!.add(const Duration(days: 14));
    return cooldownEnd.difference(DateTime.now()).inDays;
  }

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.currentName);
    _bioController = TextEditingController(text: widget.currentBio);
    _titleController = TextEditingController(text: widget.currentTitle);
    _locationController = TextEditingController(text: widget.currentLocation);

    // Format birth date if it's in ISO format
    String displayBirthDate = widget.currentBirthDate;
    if (displayBirthDate.contains('T')) {
      try {
        DateTime? dt = DateTime.tryParse(displayBirthDate);
        if (dt != null) {
          displayBirthDate =
              "${dt.day.toString().padLeft(2, '0')}/${dt.month.toString().padLeft(2, '0')}/${dt.year}";
        }
      } catch (_) {}
    }
    _birthDateController = TextEditingController(text: displayBirthDate);

    _styleController = TextEditingController(text: widget.currentWritingStyle);
    _instagramController = TextEditingController(text: widget.currentInstagram);
    _twitterController = TextEditingController(text: widget.currentTwitter);
    _tiktokController = TextEditingController(text: widget.currentTiktok);
    _customUrlController = TextEditingController(text: widget.currentCustomUrl);
    _customUrlTitleController =
        TextEditingController(text: widget.currentCustomUrlTitle);
    _channelDisplayNameController = 
        TextEditingController(text: widget.currentChannelDisplayName);

    _selectedGenres = List<String>.from(widget.currentGenres);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _bioController.dispose();
    _titleController.dispose();
    _locationController.dispose();
    _birthDateController.dispose();
    _styleController.dispose();
    _instagramController.dispose();
    _twitterController.dispose();
    _tiktokController.dispose();
    _customUrlController.dispose();
    _customUrlTitleController.dispose();
    _channelDisplayNameController.dispose();
    super.dispose();
  }

  Future<void> _getCurrentLocation() async {
      final l10n = AppLocalizations.of(context)!;
    setState(() => _isGettingLocation = true);
    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(l10n.konumIzniReddedildi)));
          }
          setState(() => _isGettingLocation = false);
          return;
        }
      }

      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);

      List<Placemark> placemarks =
          await placemarkFromCoordinates(position.latitude, position.longitude);
      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];
        String city = place.administrativeArea ?? "";
        String district = place.subAdministrativeArea ?? place.locality ?? "";

        _locationController.text = "$district, $city";

        _currentPosition = position;
      }
    } catch (e) {
      debugPrint("Konum hatası: $e");
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(l10n.konumAlinamadiE)));
      }
    } finally {
      if (mounted) setState(() => _isGettingLocation = false);
    }
  }

  Future<dynamic> _cropImage({
    required String imagePath,
    required bool isProfile,
  }) async {
    final l10n = AppLocalizations.of(context)!;
    final cropped = await ImageCropper().cropImage(
      sourcePath: imagePath,
      maxWidth: isProfile ? 1080 : 1920,
      maxHeight: isProfile ? 1080 : 1080,
      compressQuality: 95,
      compressFormat: ImageCompressFormat.jpg,
      aspectRatio: isProfile
          ? const CropAspectRatio(ratioX: 1, ratioY: 1)
          : const CropAspectRatio(ratioX: 16, ratioY: 9),
      uiSettings: [
        AndroidUiSettings(
          toolbarTitle:
              isProfile ? l10n.changeProfilePhoto : l10n.changeCoverPhoto,
          toolbarColor: Colors.black,
          toolbarWidgetColor: Colors.white,
          initAspectRatio: isProfile 
              ? CropAspectRatioPreset.square 
              : CropAspectRatioPreset.ratio16x9,
          lockAspectRatio: true,
          hideBottomControls: true,
        ),
        IOSUiSettings(
          title: isProfile ? l10n.changeProfilePhoto : l10n.changeCoverPhoto,
          aspectRatioLockEnabled: true,
          aspectRatioPickerButtonHidden: true,
          resetButtonHidden: false,
        ),
        WebUiSettings(
          context: context,
          presentStyle: WebPresentStyle.dialog,
          size: const CropperSize(width: 520, height: 520),
        ),
      ],
    );

    if (cropped != null) {
       return kIsWeb ? XFile(cropped.path) : File(cropped.path);
    }
    return null;
  }

  Future<void> _pickProfileImage() async {
    if (_isPickingImage) return;
    setState(() => _isPickingImage = true);

    try {
      final bool? proceed = await _showImageGuidelines(true);
      if (proceed != true) return;

      final picked = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 95, // High quality picking
      );
      if (picked == null) return;

      if (!mounted) return;
      final cropped = await _cropImage(
        imagePath: picked.path,
        isProfile: true,
      );

      if (cropped != null && mounted) {
        setState(() => _selectedProfileImage = cropped);
      }
    } catch (e) {
      debugPrint("Profil resmi seçme hatası: $e");
    } finally {
      if (mounted) setState(() => _isPickingImage = false);
    }
  }

  Future<void> _pickCoverImage() async {
    if (_isPickingImage) return;
    setState(() => _isPickingImage = true);

    try {
      final bool? proceed = await _showImageGuidelines(false);
      if (proceed != true) return;

      final picked = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 95, // High quality picking
      );
      if (picked == null) return;

      if (!mounted) return;
      final cropped = await _cropImage(
        imagePath: picked.path,
        isProfile: false,
      );

      if (cropped != null && mounted) {
        setState(() => _selectedCoverImage = cropped);
      }
    } catch (e) {
      debugPrint("Kapak resmi seçme hatası: $e");
    } finally {
      if (mounted) setState(() => _isPickingImage = false);
    }
  }

  Future<bool?> _showImageGuidelines(bool isProfile) async {
    final l10n = AppLocalizations.of(context)!;
    return showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        title: Row(
          children: [
            const Icon(Icons.tips_and_updates_outlined, color: Colors.orange),
            const SizedBox(width: 10),
            Text(
              l10n.gorselIipucu,
              style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              isProfile
                  ? l10n.enKaliteliGorunumIcin
                  : l10n.kapakResmiIcin169,
              style: GoogleFonts.outfit(
                  fontSize: 14, color: isDark ? Colors.white70 : Colors.black87),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(
              l10n.cancel,
              style: GoogleFonts.outfit(color: Colors.grey),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: Text(
              l10n.galeriyiAc,
              style: GoogleFonts.outfit(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _selectBirthDate() async {
    DateTime? initialDate;
    if (_birthDateController.text.isNotEmpty) {
      final parts = _birthDateController.text.split('/');
      if (parts.length == 3) {
        initialDate = DateTime.tryParse(
            "${parts[2]}-${parts[1].padLeft(2, '0')}-${parts[0].padLeft(2, '0')}");
      }
    }

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initialDate ??
          DateTime.now().subtract(const Duration(days: 365 * 20)),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() {
        _birthDateController.text =
            "${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}";
      });
    }
  }

  Future<String?> _uploadImageToStorage(
    dynamic imageFile,
    String folderName,
  ) async {
    try {
      final fileName = "${DateTime.now().millisecondsSinceEpoch}.jpg";
      final ref =
          FirebaseStorage.instance.ref().child(folderName).child(fileName);

      if (kIsWeb) {
        final bytes = await (imageFile as XFile).readAsBytes();
        await ref.putData(bytes, SettableMetadata(contentType: 'image/jpeg'));
      } else {
        await ref.putFile(imageFile as File);
      }
      return await ref.getDownloadURL();
    } catch (e) {
      return null;
    }
  }

  Future<void> _saveProfile() async {
    if (_isUploading) return;
    final l10n = AppLocalizations.of(context)!;

    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    if (mounted) setState(() => _isUploading = true);

    DocumentSnapshot snapshot;
    try {
      snapshot = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();
    } catch (e) {
      if (mounted) {
          final l10n = AppLocalizations.of(context)!;
        setState(() => _isUploading = false);
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.error(e.toString()))));
      }
      return;
    }

    if (!mounted) return;

    final data = snapshot.data() as Map<String, dynamic>?;
    final isAdmin = (data?['role'] ?? 'user') == 'admin';

    final newUsername = _titleController.text.trim();
    if (!isAdmin) {
        final l10n = AppLocalizations.of(context)!;
      if (newUsername.length < 4 || newUsername.contains(' ')) {
        if (mounted) {
          setState(() => _isUploading = false);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(l10n.usernameError),
              backgroundColor: Colors.red,
            ),
          );
        }
        return;
      }
    }

    String? newProfileUrl;
    String? newCoverUrl;

    if (_selectedProfileImage != null) {
      newProfileUrl = await _uploadImageToStorage(
        _selectedProfileImage!,
        "user_images",
      );
    }

    if (!mounted) return;

    if (_selectedCoverImage != null) {
      newCoverUrl = await _uploadImageToStorage(
        _selectedCoverImage!,
        "user_covers",
      );
    }

    if (!mounted) return;

    if (mounted) {
      final bool usernameChanged = newUsername != widget.currentTitle;
      DateTime? lastChanged = widget.usernameLastChangedAt;
      String? reserved = widget.reservedUsername;

      if (usernameChanged) {
        lastChanged = DateTime.now();
        // If they reclaim their reserved name, clear reservation.
        // If they pick a new one, reserve the old one.
        if (newUsername == widget.reservedUsername) {
          reserved = null;
        } else {
          reserved = widget.currentTitle;
        }
      }

      Navigator.pop(context, {
        "name": _nameController.text,
        "name_lowercase": _nameController.text.toLowerCase(),
        "bio": _bioController.text,
        "title": newUsername,
        "genres": _selectedGenres,
        "location": _locationController.text,
        "latitude": _currentPosition?.latitude,
        "longitude": _currentPosition?.longitude,
        "birthDate": _birthDateController.text,
        "writingStyle": _styleController.text,
        "instagram": _instagramController.text,
        "twitter": _twitterController.text,
        "tiktok": _tiktokController.text,
        "customUrl": _customUrlController.text,
        "customUrlTitle": _customUrlTitleController.text,
        "channelDisplayName": _channelDisplayNameController.text,
        "newProfileImage": newProfileUrl,
        "newCoverImage": newCoverUrl,
        "usernameLastChangedAt": lastChanged,
        "reservedUsername": reserved,
      });
    }
  }

  Widget _buildIslandCard({required List<Widget> children, String? title}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        borderRadius: BorderRadius.circular(24),
        border:
            isDark ? null : Border.all(color: Colors.orange.withValues(alpha: 0.1)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.04),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) _buildSectionTitle(title),
          ...children,
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: Theme.of(context).primaryColor,
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(
    String label,
    TextEditingController controller,
    IconData icon, {
    int maxLines = 1,
    int? maxLength,
    Widget? suffix,
    bool readOnly = false,
    VoidCallback? onTap,
    String? hint,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        maxLines: maxLines,
        maxLength: maxLength,
        readOnly: readOnly,
        onTap: onTap,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          prefixIcon:
              Icon(icon, color: Colors.orange.withValues(alpha: 0.7), size: 20),
          suffixIcon: suffix,
          filled: true,
          fillColor: isDark
              ? Colors.white.withValues(alpha: 0.05)
              : Colors.orange.withValues(alpha: 0.03),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          labelStyle: GoogleFonts.outfit(
              fontSize: 14, color: isDark ? Colors.white60 : Colors.black54),
          hintStyle: GoogleFonts.outfit(
              fontSize: 14, color: isDark ? Colors.white30 : Colors.black26),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scaffoldBgColor = Theme.of(context).scaffoldBackgroundColor;

    return Scaffold(
      backgroundColor: scaffoldBgColor,
      appBar: AppBar(
        title: Text(l10n.editProfileTitle,
            style: GoogleFonts.outfit(
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : Colors.black87)),
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon:
              Icon(Icons.close, color: isDark ? Colors.white : Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          if (_isUploading)
            const Padding(
              padding: EdgeInsets.all(10),
              child: CircularProgressIndicator(color: Colors.orange),
            )
          else
            TextButton(
              onPressed: _saveProfile,
              child: Text(
                l10n.save.toUpperCase(),
                style: GoogleFonts.outfit(
                  color: Colors.orange,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
        ],
      ),
      body: ListView(
        children: [
          // Header Section
          SizedBox(
            height: 240,
            child: Stack(
              alignment: Alignment.bottomCenter,
              children: [
                // Cover Image
                GestureDetector(
                  onTap: _pickCoverImage,
                  child: ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                        bottom: Radius.circular(32)),
                    child: Container(
                      height: 200,
                      width: double.infinity,
                      margin: const EdgeInsets.only(bottom: 40),
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        image: DecorationImage(
                          image: _selectedCoverImage != null
                              ? (kIsWeb 
                                  ? NetworkImage(_selectedCoverImage.path) 
                                  : FileImage(_selectedCoverImage as File)) as ImageProvider
                              : NetworkImage(widget.currentCoverPicUrl)
                                  as ImageProvider,
                          fit: BoxFit.cover,
                        ),
                      ),
                      child: Container(color: Colors.black.withValues(alpha: 0.1)),
                    ),
                  ),
                ),
                // Profile Image
                Positioned(
                  bottom: 10,
                  child: GestureDetector(
                    onTap: _pickProfileImage,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(3),
                          decoration: BoxDecoration(
                            color: scaffoldBgColor,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                  color: Theme.of(context)
                                      .primaryColor
                                      .withValues(alpha: 0.3),
                                  blurRadius: 20,
                                  spreadRadius: 2)
                            ],
                          ),
                          child: CircleAvatar(
                            radius: 55,
                            backgroundImage: _selectedProfileImage != null
                                ? (kIsWeb 
                                    ? NetworkImage(_selectedProfileImage.path) 
                                    : FileImage(_selectedProfileImage as File)) as ImageProvider
                                : NetworkImage(widget.currentProfilePicUrl)
                                    as ImageProvider,
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            backgroundColor: Theme.of(context).primaryColor,
                            radius: 18,
                            child: const Icon(Icons.camera_alt,
                                color: Colors.white, size: 18),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Column(
              children: [
                // Island 1: Basic Info
                _buildIslandCard(
                  title: l10n.basicInfo,
                  children: [
                    _buildTextField(l10n.displayName, _nameController,
                        Icons.person_outline),

                    // Username Policy Info Banner
                    _buildUsernamePolicyBanner(l10n, isDark),

                    _buildTextField(
                      l10n.usernameLabel,
                      _titleController,
                      Icons.alternate_email,
                      readOnly: _isUsernameCooldownActive &&
                          (_titleController.text == widget.currentTitle &&
                              widget.reservedUsername == null),
                      onTap: (_isUsernameCooldownActive &&
                              widget.reservedUsername != null)
                          ? () {
                              // Selection logic or hint for reclaim
                            }
                          : null,
                      hint: _isUsernameCooldownActive
                          ? "Reclaiming: ${widget.reservedUsername}"
                          : null,
                    ),
                    _buildTextField(l10n.bioLabel, _bioController, Icons.notes,
                        maxLines: 3, maxLength: 100),
                  ],
                ),

                // Island 2: Details
                _buildIslandCard(
                  title: l10n.details,
                  children: [
                    _buildTextField(
                      l10n.location,
                      _locationController,
                      Icons.location_on_outlined,
                      suffix: IconButton(
                        onPressed:
                            _isGettingLocation ? null : _getCurrentLocation,
                        icon: _isGettingLocation
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child:
                                    CircularProgressIndicator(strokeWidth: 2))
                            : const Icon(Icons.my_location,
                                color: Colors.orange, size: 20),
                      ),
                    ),
                    _buildTextField(
                      l10n.birthDateLabel,
                      _birthDateController,
                      Icons.cake_outlined,
                      readOnly: true,
                      onTap: _selectBirthDate,
                    ),
                    _buildTextField(l10n.writingStyle, _styleController,
                        Icons.history_edu_outlined,
                        maxLength: 10),
                  ],
                ),

                // Island: Social Media
                _buildIslandCard(
                  title: l10n.socialMedia,
                  children: [
                    _buildTextField("Instagram", _instagramController,
                        Icons.camera_alt_outlined),
                    _buildTextField("Twitter / X", _twitterController,
                        Icons.alternate_email),
                    _buildTextField(
                        "TikTok", _tiktokController, FontAwesomeIcons.tiktok),
                    const Divider(height: 32),
                    _buildTextField(
                        l10n.localeName == 'tr'
                            ? "Özel Link Başlığı"
                            : "Custom Link Title",
                        _customUrlTitleController,
                        Icons.title,
                        maxLength: 10),
                    _buildTextField(
                        l10n.localeName == 'tr'
                            ? "Özel Link URL"
                            : "Custom Link URL",
                        _customUrlController,
                        Icons.link),
                    const Divider(height: 32),
                    _buildTextField(
                        l10n.localeName == 'tr'
                            ? "Profildeki Kanal Adı"
                            : "Channel Name on Profile",
                        _channelDisplayNameController,
                        Icons.chat_bubble_outline_rounded,
                        maxLength: 18),
                  ],
                ),

                // Island 3: Genres
                _buildIslandCard(
                  title: l10n.favGenre,
                  children: [
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      children: allAppCategories.map((genre) {
                        final selected = _selectedGenres.contains(genre);
                        final translatedGenre =
                            CategoryHelper.getTranslatedCategory(
                                context, genre);
                        return ChoiceChip(
                          label: Text(translatedGenre.toUpperCase(),
                              style: const TextStyle(fontSize: 11)),
                          selected: selected,
                          onSelected: (val) {
                            setState(() {
                              _selectedGenres.clear();
                              _selectedGenres.add(genre);
                            });
                          },
                          selectedColor: Theme.of(context).primaryColor,
                          labelStyle: TextStyle(
                              color: selected ? Colors.white : Colors.grey[700],
                              fontWeight: selected
                                  ? FontWeight.bold
                                  : FontWeight.normal),
                          backgroundColor:
                              Theme.of(context).primaryColor.withValues(alpha: 0.05),
                        );
                      }).toList(),
                    ),
                  ],
                ),

                // Save Button
                const SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  height: 55,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: [
                      Theme.of(context).primaryColor,
                      Colors.deepOrange
                    ]),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                          color:
                              Theme.of(context).primaryColor.withValues(alpha: 0.3),
                          blurRadius: 12,
                          offset: const Offset(0, 6))
                    ],
                  ),
                  child: ElevatedButton(
                    onPressed: _saveProfile,
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16))),
                    child: Text(l10n.save.toUpperCase(),
                        style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.2)),
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUsernamePolicyBanner(AppLocalizations l10n, bool isDark) {
      final l10n = AppLocalizations.of(context)!;
    if (!_isUsernameCooldownActive) {
      return Container(
        padding: const EdgeInsets.all(12),
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: Colors.orange.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.orange.withValues(alpha: 0.2)),
        ),
        child: Row(
          children: [
            const Icon(Icons.info_outline, color: Colors.orange, size: 20),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                l10n.localeName == 'tr'
                    ? "Kullanıcı adınızı 2 haftada bir değiştirebilirsiniz. Eski adınızı 2 hafta içinde geri alabilirsiniz."
                    : "You can change your username every 2 weeks. You can reclaim your old name within this period.",
                style: GoogleFonts.outfit(
                    fontSize: 12,
                    color: isDark ? Colors.white70 : Colors.black87),
              ),
            ),
          ],
        ),
      );
    } else {
      final int days = _remainingCooldownDays;
      final bool canReclaim = widget.reservedUsername != null;
      return Container(
        padding: const EdgeInsets.all(12),
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: Colors.blue.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.blue.withValues(alpha: 0.2)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.timer_outlined, color: Colors.blue, size: 20),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    l10n.localeName == 'tr'
                        ? "Kullanıcı adı değişikliği kısıtlı. $days gün sonra yeni bir isim seçebilirsiniz."
                        : "Username change restricted. You can pick a new name in $days days.",
                    style: GoogleFonts.outfit(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : Colors.black87),
                  ),
                ),
              ],
            ),
            if (canReclaim) ...[
              const SizedBox(height: 8),
              Text(
                l10n.localeName == 'tr'
                    ? "Not: '${widget.reservedUsername}' ismini şu an geri alabilirsiniz."
                    : "Note: You can still reclaim '${widget.reservedUsername}' right now.",
                style: GoogleFonts.outfit(
                    fontSize: 11,
                    color: isDark ? Colors.white60 : Colors.black54),
              ),
            ]
          ],
        ),
      );
    }
  }
}
