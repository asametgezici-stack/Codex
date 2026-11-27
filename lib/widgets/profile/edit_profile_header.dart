import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:universal_io/io.dart' as io;
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:image_cropper/image_cropper.dart';

class EditProfileHeader extends StatelessWidget {
  final dynamic selectedProfileImage;
  final String currentProfilePicUrl;
  final dynamic selectedCoverImage;
  final String currentCoverPicUrl;
  final bool isMobile;
  final VoidCallback onPickProfile;
  final VoidCallback onPickCover;

  const EditProfileHeader({
    super.key,
    required this.selectedProfileImage,
    required this.currentProfilePicUrl,
    required this.selectedCoverImage,
    required this.currentCoverPicUrl,
    this.isMobile = false,
    required this.onPickProfile,
    required this.onPickCover,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    ImageProvider _getImageProvider(dynamic selected, String current) {
      if (selected == null) return NetworkImage(current);
      if (kIsWeb) {
        if (selected is XFile) return NetworkImage(selected.path);
        if (selected is CroppedFile) return NetworkImage(selected.path);
      }
      return FileImage(selected as io.File);
    }

    if (isMobile) {
      final scaffoldBgColor = Theme.of(context).scaffoldBackgroundColor;
      return SizedBox(
        height: 240,
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            // Cover Photo
            GestureDetector(
              onTap: onPickCover,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Container(
                  height: 180,
                  width: double.infinity,
                  margin: const EdgeInsets.only(bottom: 50),
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    image: DecorationImage(
                      image: _getImageProvider(
                          selectedCoverImage, currentCoverPicUrl),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.3)
                        ],
                      ),
                    ),
                    child: const Icon(Icons.camera_alt,
                        color: Colors.white, size: 30),
                  ),
                ),
              ),
            ),
            // Profile Photo
            Positioned(
              bottom: 10,
              child: GestureDetector(
                onTap: onPickProfile,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                          color: scaffoldBgColor, shape: BoxShape.circle),
                      child: CircleAvatar(
                        radius: 50,
                        backgroundImage: _getImageProvider(
                            selectedProfileImage, currentProfilePicUrl),
                      ),
                    ),
                    Positioned(
                      bottom: 4,
                      right: 4,
                      child: CircleAvatar(
                        backgroundColor: Colors.orange,
                        radius: 16,
                        child: const Icon(Icons.camera_alt,
                            color: Colors.white, size: 16),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    }

    // Web Dashboard Layout
    return Column(
      children: [
        // Cover Photo Section
        _buildBrandingCard(
          title: l10n.kapakFotografi,
          subtitle: l10n.kapakFotografiSubtitle,
          onTap: onPickCover,
          preview: Container(
            height: 120,
            width: double.infinity,
            decoration: BoxDecoration(
              color: isDark ? Colors.white10 : Colors.black12,
              borderRadius: BorderRadius.circular(12),
              image: DecorationImage(
                image:
                    _getImageProvider(selectedCoverImage, currentCoverPicUrl),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
        const SizedBox(height: 24),
        // Profile Photo Section
        _buildBrandingCard(
          title: l10n.profilFotografi,
          subtitle: l10n.profilFotografiSubtitle,
          onTap: onPickProfile,
          preview: Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.orange, width: 2),
              image: DecorationImage(
                image: _getImageProvider(
                    selectedProfileImage, currentProfilePicUrl),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBrandingCard(
      {required String title,
      required String subtitle,
      required VoidCallback onTap,
      required Widget preview}) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final l10n = AppLocalizations.of(context)!;
        final isDark = Theme.of(context).brightness == Brightness.dark;
        return Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: isDark ? Colors.white.withOpacity(0.03) : Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
                color:
                    isDark ? Colors.white10 : Colors.black.withOpacity(0.05)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Preview Area
              Expanded(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: GoogleFonts.outfit(
                            fontSize: 16, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text(subtitle,
                        style: GoogleFonts.outfit(
                            fontSize: 13,
                            color: isDark ? Colors.grey : Colors.black54)),
                    const SizedBox(height: 20),
                    ElevatedButton.icon(
                      onPressed: onTap,
                      icon: const Icon(Icons.upload_outlined, size: 18),
                      label: Text(l10n.degistir),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 12),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 40),
              // Actual Preview
              Expanded(
                flex: 3,
                child: preview,
              ),
            ],
          ),
        );
      },
    );
  }
}
