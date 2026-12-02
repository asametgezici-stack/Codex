import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../theme/mobile_folio_theme.dart';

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
    final t = context.folio;

    return Center(
      child: GestureDetector(
        onTap: () {
          HapticFeedback.lightImpact();
          onPick();
        },
        child: Container(
          width: 152,
          height: 222,
          decoration: BoxDecoration(
            color: t.surfaceCard,
            borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
            image: selectedImage != null
                ? DecorationImage(
                    image: FileImage(selectedImage!), fit: BoxFit.cover)
                : null,
            border: Border.all(
              color: selectedImage != null ? t.signalCoral : t.borderSubtle,
              width: selectedImage != null ? 1.5 : FolioMetrics.hairline,
            ),
          ),
          child: selectedImage == null
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: t.signalCoral.withValues(alpha: 0.14),
                            borderRadius:
                                BorderRadius.circular(FolioMetrics.midRadius),
                          ),
                          child: Icon(Icons.add_photo_alternate_outlined,
                              size: 26, color: t.signalCoral),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          l10n.coverSelect,
                          textAlign: TextAlign.center,
                          style: FolioTypography.mono(
                            color: t.inkSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              : null,
        ),
      ),
    );
  }
}
