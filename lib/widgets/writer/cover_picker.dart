import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

class CoverPicker extends StatelessWidget {
  final File? selectedImage;
  final VoidCallback onPick;

  const CoverPicker({
    super.key,
    required this.selectedImage,
    required this.onPick,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Center(
      child: GestureDetector(
        onTap: onPick,
        child: Container(
          width: 150,
          height: 220,
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(12),
            image: selectedImage != null
                ? DecorationImage(
                    image: FileImage(selectedImage!), fit: BoxFit.cover)
                : null,
            border: Border.all(
              color: theme.colorScheme.outline.withOpacity(0.5),
              width: 2,
            ),
          ),
          child: selectedImage == null
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.add_photo_alternate_outlined,
                          size: 48, color: theme.colorScheme.primary),
                      const SizedBox(height: 12),
                      Text(l10n.coverSelect,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.montserrat(
                              fontWeight: FontWeight.w600,
                              color: theme.colorScheme.secondary)),
                    ],
                  ),
                )
              : null,
        ),
      ),
    );
  }
}
