import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../services/popup_announcement_service.dart';
import '../../providers/locale_provider.dart';
import '../../gen_l10n/app_localizations.dart';

class PopupAnnouncementDialog extends StatefulWidget {
  final PopupAnnouncement popup;
  final VoidCallback onActionTap;
  final bool isPreview;

  const PopupAnnouncementDialog({
    super.key,
    required this.popup,
    required this.onActionTap,
    this.isPreview = false,
  });

  @override
  State<PopupAnnouncementDialog> createState() => _PopupAnnouncementDialogState();
}

class _PopupAnnouncementDialogState extends State<PopupAnnouncementDialog> {
  late String _previewLang;

  @override
  void initState() {
    super.initState();
    _previewLang = PopupAnnouncementService.getDeviceOrBrowserLanguage();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final deviceLang = PopupAnnouncementService.getDeviceOrBrowserLanguage(context);
    final preferredLangs = PopupAnnouncementService.getPreferredLanguages(context);
    final effectiveLang = widget.isPreview ? _previewLang : deviceLang;

    final title = widget.popup.getLocalizedTitle(effectiveLang, widget.isPreview ? null : preferredLangs);
    final message = widget.popup.getLocalizedMessage(effectiveLang, widget.isPreview ? null : preferredLangs);
    final buttonText = widget.popup.getLocalizedActionButtonText(effectiveLang, widget.isPreview ? null : preferredLangs);

    final hasImage = widget.popup.imageUrl != null && widget.popup.imageUrl!.isNotEmpty;
    final hasAction = (buttonText.isNotEmpty) ||
        (widget.popup.actionUrl != null && widget.popup.actionUrl!.isNotEmpty);

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 480),
        child: Container(
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF161622) : Colors.white,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: isDark ? Colors.white12 : Colors.black12,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.4),
                blurRadius: 30,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // 1. Banner Image (if available)
                  if (hasImage)
                    Stack(
                      children: [
                        SizedBox(
                          height: 190,
                          width: double.infinity,
                          child: Image.network(
                            widget.popup.imageUrl!,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) => Container(
                              color: const Color(0xFF6C5CE7).withValues(alpha: 0.15),
                              child: const Icon(Icons.campaign_rounded, size: 48, color: Color(0xFF6C5CE7)),
                            ),
                          ),
                        ),
                        Positioned(
                          top: 12,
                          right: 12,
                          child: InkWell(
                            onTap: () => Navigator.pop(context),
                            borderRadius: BorderRadius.circular(20),
                            child: Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.6),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.close_rounded, color: Colors.white, size: 20),
                            ),
                          ),
                        ),
                        if (widget.isPreview)
                          Positioned(
                            top: 12,
                            left: 12,
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.orange.shade800,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                "${l10n.popupPreview.toUpperCase()} (${effectiveLang.toUpperCase()})",
                                style: GoogleFonts.outfit(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                      ],
                    )
                  else
                    // Header Bar with Close icon when no image
                    Padding(
                      padding: const EdgeInsets.fromLTRB(24, 20, 16, 0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                            decoration: BoxDecoration(
                              color: const Color(0xFF6C5CE7).withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.campaign_rounded, size: 16, color: Color(0xFF6C5CE7)),
                                const SizedBox(width: 6),
                                Text(
                                  widget.isPreview ? "${l10n.popupPreview.toUpperCase()} (${effectiveLang.toUpperCase()})" : l10n.popupAnnouncements.toUpperCase(),
                                  style: GoogleFonts.outfit(
                                    color: const Color(0xFF6C5CE7),
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            icon: Icon(Icons.close_rounded, color: isDark ? Colors.white60 : Colors.black54),
                            onPressed: () => Navigator.pop(context),
                          ),
                        ],
                      ),
                    ),

                  // 2. Preview Language Selector Bar (Only in Admin Preview Mode)
                  if (widget.isPreview)
                    Container(
                      margin: const EdgeInsets.fromLTRB(24, 12, 24, 0),
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: isDark ? Colors.white.withValues(alpha: 0.06) : Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: isDark ? Colors.white12 : Colors.black12),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.translate_rounded, size: 16, color: Color(0xFF6C5CE7)),
                          const SizedBox(width: 8),
                          Text("${l10n.popupPreview}:", style: GoogleFonts.outfit(fontSize: 12, fontWeight: FontWeight.bold)),
                          const Spacer(),
                          DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: _previewLang,
                              isDense: true,
                              items: kSupportedLanguageCodes.map((code) {
                                final name = kLanguageNames[code] ?? code.toUpperCase();
                                return DropdownMenuItem(
                                  value: code,
                                  child: Text(name, style: GoogleFonts.outfit(fontSize: 12.5)),
                                );
                              }).toList(),
                              onChanged: (val) {
                                if (val != null) setState(() => _previewLang = val);
                              },
                            ),
                          ),
                        ],
                      ),
                    ),

                  // 3. Content Body
                  Padding(
                    padding: EdgeInsets.fromLTRB(24, hasImage ? 20 : 12, 24, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (hasImage) ...[
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: const Color(0xFF6C5CE7).withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              l10n.popupAnnouncements.toUpperCase(),
                              style: GoogleFonts.outfit(
                                color: const Color(0xFF6C5CE7),
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                        ],

                        // Localized Title
                        Text(
                          title,
                          style: GoogleFonts.outfit(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: isDark ? Colors.white : Colors.black87,
                            height: 1.25,
                          ),
                        ),
                        const SizedBox(height: 14),

                        // Localized Message Text
                        Text(
                          message,
                          style: GoogleFonts.outfit(
                            fontSize: 14.5,
                            height: 1.6,
                            color: isDark ? Colors.white70 : Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 24),

                        // Action Buttons
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () => Navigator.pop(context),
                                style: OutlinedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(vertical: 14),
                                  side: BorderSide(color: isDark ? Colors.white24 : Colors.black26),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                ),
                                child: Text(
                                  l10n.close,
                                  style: GoogleFonts.outfit(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: isDark ? Colors.white70 : Colors.black87,
                                  ),
                                ),
                              ),
                            ),
                            if (hasAction) ...[
                              const SizedBox(width: 12),
                              Expanded(
                                flex: 2,
                                child: ElevatedButton.icon(
                                  onPressed: () {
                                    Navigator.pop(context);
                                    widget.onActionTap();
                                  },
                                  icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                                  label: Text(
                                    buttonText,
                                    style: GoogleFonts.outfit(fontSize: 14, fontWeight: FontWeight.bold),
                                  ),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF6C5CE7),
                                    foregroundColor: Colors.white,
                                    elevation: 0,
                                    padding: const EdgeInsets.symmetric(vertical: 14),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
