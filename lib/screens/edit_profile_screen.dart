import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:image_cropper/image_cropper.dart';
import '../services/image_compression_service.dart';
import '../services/username_service.dart';
import '../data/global_data.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';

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
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );

      List<Placemark> placemarks =
          await placemarkFromCoordinates(position.latitude, position.longitude);
      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];
        String city = place.administrativeArea ?? "";
        String district = place.subAdministrativeArea ?? place.locality ?? "";

        _locationController.text = "$district, $city";
      }
    } catch (e) {
      debugPrint("Konum hatası: $e");
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('${l10n.konumAlinamadiE}: $e')));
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
    final t = context.folio;
    return showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
          side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
        ),
        backgroundColor: t.surfaceCard,
        title: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: t.signalCoral.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(FolioMetrics.innerRadius),
                border: Border.all(
                  color: t.signalCoral.withValues(alpha: 0.3),
                  width: FolioMetrics.hairline,
                ),
              ),
              child: Icon(
                Icons.tips_and_updates_outlined,
                color: t.signalCoral,
                size: 18,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                l10n.gorselIipucu,
                style: FolioTypography.display(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: t.inkPrimary,
                ),
              ),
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
              style: FolioTypography.body(
                fontSize: 14,
                height: 1.45,
                color: t.inkSecondary,
              ),
            ),
          ],
        ),
        actionsPadding: const EdgeInsets.fromLTRB(20, 0, 20, 18),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(
              l10n.cancel,
              style: FolioTypography.body(
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
                color: t.inkMuted,
              ),
            ),
          ),
          FolioTactileButton(
            label: l10n.continueAction,
            height: 40,
            onPressed: () => Navigator.pop(ctx, true),
          ),
        ],
      ),
    );
  }

  Future<void> _selectBirthDate() async {
    DateTime? initialDate;
    final rawDate = _birthDateController.text.trim();
    if (rawDate.isNotEmpty) {
      initialDate = DateTime.tryParse(rawDate);
      if (initialDate == null) {
        final parts = rawDate.split('/');
        if (parts.length == 3) {
          initialDate = DateTime.tryParse(
              "${parts[2]}-${parts[1].padLeft(2, '0')}-${parts[0].padLeft(2, '0')}");
        }
      }
    }

    final now = DateTime.now();
    final maxBirthDate = DateTime(now.year - 13, now.month, now.day);
    DateTime safeInitial = initialDate ?? DateTime(now.year - 20, now.month, now.day);
    if (safeInitial.isAfter(maxBirthDate)) safeInitial = maxBirthDate;
    if (safeInitial.isBefore(DateTime(1900))) safeInitial = DateTime(1990);

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: safeInitial,
      firstDate: DateTime(1900),
      lastDate: maxBirthDate,
    );

    if (picked != null && mounted) {
      setState(() {
        _birthDateController.text =
            "${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";
      });
    }
  }

  Future<String?> _uploadImageToStorage(
    dynamic imageFile,
    String folderName,
  ) async {
    try {
      final uid = FirebaseAuth.instance.currentUser?.uid ?? 'user';
      final fileName = "${uid}_${DateTime.now().millisecondsSinceEpoch}.jpg";
      final preset = (folderName == 'user_avatars' ||
              folderName == 'user_images' ||
              folderName == 'user_profiles')
          ? ImageUploadPreset.avatar
          : (folderName == 'user_banners' || folderName == 'user_covers'
              ? ImageUploadPreset.banner
              : ImageUploadPreset.cover);
      return await ImageCompressionService.uploadImage(
        file: imageFile,
        storagePath: '$folderName/$fileName',
        preset: preset,
      );
    } catch (e) {
      return null;
    }
  }

  Future<void> _saveProfile() async {
    if (_isUploading) return;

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

    final oldSlug = UsernameService.normalizeSlug(widget.currentTitle);
    final newSlug = UsernameService.normalizeSlug(_titleController.text);
    final bool usernameChanged = newSlug.isNotEmpty && newSlug != oldSlug;
    final String newUsername =
        newSlug.isNotEmpty ? '@$newSlug' : widget.currentTitle;

    if (usernameChanged) {
      final l10n = AppLocalizations.of(context)!;
      if (!isAdmin && _isUsernameCooldownActive) {
        if (mounted) {
          setState(() => _isUploading = false);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(l10n.usernameCooldownError),
              backgroundColor: Colors.red,
            ),
          );
        }
        return;
      }
      final fmt = UsernameService.validateFormat(newSlug);
      if (!fmt.valid) {
        if (mounted) {
          setState(() => _isUploading = false);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                fmt.reason == 'reserved'
                    ? l10n.usernameReserved
                    : l10n.usernameFormatHint,
              ),
              backgroundColor: Colors.red,
            ),
          );
        }
        return;
      }
      final avail = await UsernameService.instance.checkAvailability(
        newSlug,
        requesterUid: user.uid,
      );
      if (!avail.available) {
        if (mounted) {
          setState(() => _isUploading = false);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                avail.reason == 'reserved'
                    ? l10n.usernameReserved
                    : l10n.usernameTaken,
              ),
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
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: FolioBentoCard(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (title != null) _buildSectionTitle(title),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: FolioSectionHeader(
        title: title,
        padding: EdgeInsets.zero,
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
    final t = context.folio;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        maxLines: maxLines,
        maxLength: maxLength,
        readOnly: readOnly,
        onTap: onTap,
        style: FolioTypography.body(fontSize: 14.5, color: t.inkPrimary),
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          prefixIcon: Icon(icon, color: t.signalCoral, size: 19),
          suffixIcon: suffix,
          filled: true,
          fillColor: t.surfaceElevated,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
            borderSide: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
            borderSide: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
            borderSide: BorderSide(color: t.signalCoral, width: 1.4),
          ),
          labelStyle: FolioTypography.body(fontSize: 13.5, color: t.inkSecondary),
          hintStyle: FolioTypography.body(fontSize: 13.5, color: t.inkMuted),
          counterStyle: FolioTypography.mono(fontSize: 10.5, color: t.inkMuted),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    return Scaffold(
      backgroundColor: t.bgCanvas,
      appBar: AppBar(
        backgroundColor: t.bgCanvas,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leadingWidth: 58,
        leading: Padding(
          padding: const EdgeInsets.only(left: 14, top: 8, bottom: 8),
          child: FolioIconButton(
            icon: Icons.close_rounded,
            size: 40,
            onPressed: () => Navigator.pop(context),
          ),
        ),
        title: Row(
          children: [
            Flexible(
              child: FolioMonoBadge(
                label: folioUpper(context, l10n.editProfileTitle),
                backgroundColor: t.surfaceElevated,
                textColor: t.inkPrimary,
                borderColor: t.borderSubtle,
                fontSize: 12.5,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 5,
                ),
              ),
            ),
          ],
        ),
        actions: [
          if (_isUploading)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
              child: SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2.2,
                  color: t.signalCoral,
                ),
              ),
            )
          else
            Padding(
              padding: const EdgeInsets.only(right: 14, top: 9, bottom: 9),
              child: FolioTactileButton(
                label: folioUpper(context, l10n.save),
                height: 36,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                onPressed: _saveProfile,
              ),
            ),
        ],
      ),
      body: ListView(
        children: [
          // Header Section
          SizedBox(
            height: 244,
            child: Stack(
              alignment: Alignment.bottomCenter,
              children: [
                // Cover Image
                GestureDetector(
                  onTap: _pickCoverImage,
                  child: Container(
                    height: 196,
                    width: double.infinity,
                    margin: const EdgeInsets.fromLTRB(16, 8, 16, 42),
                    decoration: BoxDecoration(
                      color: t.surfaceElevated,
                      borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
                      border: Border.all(
                        color: t.borderSubtle,
                        width: FolioMetrics.hairline,
                      ),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        if (_selectedCoverImage != null ||
                            widget.currentCoverPicUrl.trim().isNotEmpty)
                          Image(
                            image: _selectedCoverImage != null
                                ? (kIsWeb
                                    ? NetworkImage(_selectedCoverImage.path)
                                    : FileImage(_selectedCoverImage as File))
                                    as ImageProvider
                                : NetworkImage(widget.currentCoverPicUrl.trim())
                                    as ImageProvider,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) =>
                                Container(color: t.surfaceElevated),
                          )
                        else
                          Container(color: t.surfaceElevated),
                        Container(color: Colors.black.withValues(alpha: 0.14)),
                        Positioned(
                          top: 12,
                          right: 12,
                          child: Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.62),
                              borderRadius: BorderRadius.circular(
                                FolioMetrics.innerRadius + 2,
                              ),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.2),
                                width: FolioMetrics.hairline,
                              ),
                            ),
                            child: const Icon(
                              Icons.photo_camera_outlined,
                              color: Colors.white,
                              size: 17,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // Profile Image
                Positioned(
                  bottom: 6,
                  child: GestureDetector(
                    onTap: _pickProfileImage,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: t.bgCanvas,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: t.borderSubtle,
                              width: FolioMetrics.hairline,
                            ),
                          ),
                          child: CircleAvatar(
                            radius: 54,
                            backgroundColor: t.surfaceElevated,
                            backgroundImage: _selectedProfileImage != null
                                ? (kIsWeb
                                    ? NetworkImage(_selectedProfileImage.path)
                                    : FileImage(_selectedProfileImage as File))
                                    as ImageProvider
                                : (widget.currentProfilePicUrl.trim().isNotEmpty
                                    ? NetworkImage(
                                            widget.currentProfilePicUrl.trim())
                                        as ImageProvider
                                    : null),
                            child: (_selectedProfileImage == null &&
                                    widget.currentProfilePicUrl.trim().isEmpty)
                                ? Icon(Icons.person_rounded,
                                    size: 46, color: t.inkMuted)
                                : null,
                          ),
                        ),
                        Positioned(
                          bottom: 2,
                          right: 2,
                          child: Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: t.signalCoral,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: t.bgCanvas,
                                width: 2.5,
                              ),
                            ),
                            child: const Icon(
                              Icons.camera_alt_rounded,
                              color: Colors.white,
                              size: 16,
                            ),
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
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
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
                            ? SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: t.signalCoral,
                                ),
                              )
                            : Icon(
                                Icons.my_location_rounded,
                                color: t.signalCoral,
                                size: 20,
                              ),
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
                    Divider(height: 30, color: t.borderSubtle),
                    _buildTextField(
                        l10n.ozelLinkBasligi,
                        _customUrlTitleController,
                        Icons.title,
                        maxLength: 10),
                    _buildTextField(
                        l10n.ozelLinkUrl,
                        _customUrlController,
                        Icons.link),
                    Divider(height: 30, color: t.borderSubtle),
                    _buildTextField(
                        l10n.channelNameOnProfile,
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
                      runSpacing: 8,
                      children: allAppCategories.map((genre) {
                        final selected = _selectedGenres.contains(genre);
                        final translatedGenre =
                            CategoryHelper.getTranslatedCategory(
                                context, genre);
                        return ChoiceChip(
                          showCheckmark: false,
                          label: Text(
                            translatedGenre.toUpperCase(),
                            style: FolioTypography.mono(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.6,
                              color: selected ? t.contrastInk : t.inkSecondary,
                            ),
                          ),
                          selected: selected,
                          onSelected: (val) {
                            setState(() {
                              if (selected) {
                                _selectedGenres.remove(genre);
                              } else if (_selectedGenres.length < 4) {
                                _selectedGenres.add(genre);
                              }
                            });
                          },
                          selectedColor: t.contrastBlock,
                          backgroundColor: t.surfaceElevated,
                          side: BorderSide(
                            color: selected ? t.contrastBlock : t.borderSubtle,
                            width: FolioMetrics.hairline,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              FolioMetrics.innerRadius + 2,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),

                // Save Button
                const SizedBox(height: 8),
                FolioTactileButton(
                  label: folioUpper(context, l10n.save),
                  leadingIcon: Icons.check_rounded,
                  expanded: true,
                  height: 52,
                  phase: _isUploading
                      ? FolioButtonPhase.loading
                      : FolioButtonPhase.idle,
                  onPressed: _isUploading ? null : _saveProfile,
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
    final t = context.folio;
    if (!_isUsernameCooldownActive) {
      return Container(
        padding: const EdgeInsets.all(12),
        margin: const EdgeInsets.only(bottom: 14),
        decoration: BoxDecoration(
          color: t.signalCoral.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
          border: Border.all(
            color: t.signalCoral.withValues(alpha: 0.25),
            width: FolioMetrics.hairline,
          ),
        ),
        child: Row(
          children: [
            Icon(Icons.info_outline_rounded, color: t.signalCoral, size: 19),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                l10n.kullaniciAdinizi2Haftada,
                style: FolioTypography.body(
                  fontSize: 12,
                  height: 1.4,
                  color: t.inkSecondary,
                ),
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
        margin: const EdgeInsets.only(bottom: 14),
        decoration: BoxDecoration(
          color: t.petrolTeal.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
          border: Border.all(
            color: t.petrolTeal.withValues(alpha: 0.25),
            width: FolioMetrics.hairline,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.timer_outlined, color: t.petrolTeal, size: 19),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    l10n.usernameChangeRestrictedDays(days.toString()),
                    style: FolioTypography.body(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: t.inkPrimary,
                    ),
                  ),
                ),
              ],
            ),
            if (canReclaim) ...[
              const SizedBox(height: 6),
              Text(
                l10n.reservedUsernameReclaimNote(widget.reservedUsername!),
                style: FolioTypography.body(
                  fontSize: 11.5,
                  color: t.inkSecondary,
                ),
              ),
            ]
          ],
        ),
      );
    }
  }
}
