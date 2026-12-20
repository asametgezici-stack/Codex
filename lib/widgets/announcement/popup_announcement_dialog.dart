import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../services/popup_announcement_service.dart';
import '../../providers/locale_provider.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_bento.dart';
import '../mobile/folio_buttons.dart';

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
  String? _previewPlatformOs;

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

    final resolvedActionUrl = widget.popup.resolveActionUrlForCurrentDevice(
      forceOs: widget.isPreview ? _previewPlatformOs : null,
    );
    final hasImage = widget.popup.imageUrl != null && widget.popup.imageUrl!.isNotEmpty;
    final bool hasAction = (resolvedActionUrl != null && resolvedActionUrl.isNotEmpty) ||
        (!widget.popup.isUpdate && buttonText.isNotEmpty && widget.isPreview);

    if (!kIsWeb) {
      final t = context.folio;
      final isUpdate = widget.popup.isUpdate;
      final isForced = isUpdate && widget.popup.isForceUpdate && !widget.isPreview;
      final versionText = (widget.popup.updateVersion ?? '').trim();

      final IconData headerIcon = isUpdate
          ? Icons.system_update_rounded
          : Icons.campaign_rounded;
      final String badgeText = widget.isPreview
          ? "${folioUpper(context, l10n.popupPreview)} (${effectiveLang.toUpperCase()})"
          : (isUpdate
              ? (versionText.isNotEmpty
                  ? l10n.popupNewUpdateWithVersion(versionText)
                  : l10n.popupNewUpdateUpper)
              : folioUpper(context, l10n.popupAnnouncements));

      return PopScope(
        canPop: !isForced,
        child: Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
          ),
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Container(
              decoration: BoxDecoration(
                color: t.surfaceCard,
                borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
                border: Border.all(
                  color: t.borderSubtle,
                  width: FolioMetrics.hairline,
                ),
              ),
              clipBehavior: Clip.antiAlias,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (hasImage)
                      Stack(
                        children: [
                          SizedBox(
                            height: 190,
                            width: double.infinity,
                            child: Image.network(
                              widget.popup.imageUrl!,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) =>
                                  Container(
                                color: t.surfaceElevated,
                                child: Icon(
                                  headerIcon,
                                  size: 46,
                                  color: t.signalCoral,
                                ),
                              ),
                            ),
                          ),
                          if (!isForced)
                            Positioned(
                              top: 10,
                              right: 10,
                              child: FolioIconButton(
                                icon: Icons.close_rounded,
                                size: 36,
                                backgroundColor:
                                    Colors.black.withValues(alpha: 0.65),
                                iconColor: Colors.white,
                                borderColor: Colors.white.withValues(alpha: 0.2),
                                onPressed: () => Navigator.pop(context),
                              ),
                            ),
                          if (widget.isPreview || isUpdate)
                            Positioned(
                              top: 12,
                              left: 12,
                              child: FolioMonoBadge(
                                label: badgeText,
                                backgroundColor: isUpdate ? t.petrolTeal : t.signalCoral,
                                textColor: Colors.white,
                              ),
                            ),
                        ],
                      )
                    else
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 18, 14, 0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Flexible(
                              child: FolioMonoBadge(
                                label: badgeText,
                                icon: headerIcon,
                                backgroundColor: (isUpdate ? t.petrolTeal : t.signalCoral)
                                    .withValues(alpha: 0.12),
                                textColor: isUpdate ? t.petrolTeal : t.signalCoral,
                                borderColor: (isUpdate ? t.petrolTeal : t.signalCoral)
                                    .withValues(alpha: 0.28),
                              ),
                            ),
                            if (!isForced)
                              FolioIconButton(
                                icon: Icons.close_rounded,
                                size: 36,
                                onPressed: () => Navigator.pop(context),
                              ),
                          ],
                        ),
                      ),
                    if (widget.isPreview)
                      Container(
                        margin: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: t.surfaceElevated,
                          borderRadius:
                              BorderRadius.circular(FolioMetrics.midRadius),
                          border: Border.all(
                            color: t.borderSubtle,
                            width: FolioMetrics.hairline,
                          ),
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Icon(Icons.translate_rounded,
                                    size: 16, color: t.signalCoral),
                                const SizedBox(width: 8),
                                Text(
                                  "${l10n.popupPreview}:",
                                  style: FolioTypography.body(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: t.inkPrimary,
                                  ),
                                ),
                                const Spacer(),
                                DropdownButtonHideUnderline(
                                  child: DropdownButton<String>(
                                    value: _previewLang,
                                    dropdownColor: t.surfaceCard,
                                    isDense: true,
                                    items: kSupportedLanguageCodes.map((code) {
                                      final name =
                                          kLanguageNames[code] ?? code.toUpperCase();
                                      return DropdownMenuItem(
                                        value: code,
                                        child: Text(
                                          name,
                                          style: FolioTypography.body(
                                            fontSize: 12.5,
                                            color: t.inkPrimary,
                                          ),
                                        ),
                                      );
                                    }).toList(),
                                    onChanged: (val) {
                                      if (val != null) {
                                        setState(() => _previewLang = val);
                                      }
                                    },
                                  ),
                                ),
                              ],
                            ),
                            if (isUpdate) ...[
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  Icon(Icons.devices_rounded,
                                      size: 15, color: t.petrolTeal),
                                  const SizedBox(width: 8),
                                  Text(
                                    l10n.popupStoreTestLabel,
                                    style: FolioTypography.body(
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w600,
                                      color: t.inkSecondary,
                                    ),
                                  ),
                                  const Spacer(),
                                  ChoiceChip(
                                    label: const Text("Android", style: TextStyle(fontSize: 11)),
                                    selected: (_previewPlatformOs ?? 'android') == 'android',
                                    visualDensity: VisualDensity.compact,
                                    onSelected: (_) =>
                                        setState(() => _previewPlatformOs = 'android'),
                                  ),
                                  const SizedBox(width: 6),
                                  ChoiceChip(
                                    label: const Text("iOS", style: TextStyle(fontSize: 11)),
                                    selected: _previewPlatformOs == 'ios',
                                    visualDensity: VisualDensity.compact,
                                    onSelected: (_) =>
                                        setState(() => _previewPlatformOs = 'ios'),
                                  ),
                                ],
                              ),
                            ],
                          ],
                        ),
                      ),
                    Padding(
                      padding: EdgeInsets.fromLTRB(
                        20,
                        hasImage ? 18 : 12,
                        20,
                        22,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (hasImage) ...[
                            FolioMonoBadge(
                              label: isUpdate && versionText.isNotEmpty
                                  ? l10n.popupNewUpdateWithVersion(versionText)
                                  : (isUpdate
                                      ? l10n.popupNewUpdateUpper
                                      : folioUpper(context, l10n.popupAnnouncements)),
                              backgroundColor: (isUpdate ? t.petrolTeal : t.signalCoral)
                                  .withValues(alpha: 0.12),
                              textColor: isUpdate ? t.petrolTeal : t.signalCoral,
                              borderColor: (isUpdate ? t.petrolTeal : t.signalCoral)
                                  .withValues(alpha: 0.25),
                            ),
                            const SizedBox(height: 10),
                          ],
                          Text(
                            title,
                            style: FolioTypography.display(
                              fontSize: 21,
                              fontWeight: FontWeight.w800,
                              color: t.inkPrimary,
                              height: 1.25,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            message,
                            style: FolioTypography.body(
                              fontSize: 14.5,
                              height: 1.55,
                              color: t.inkSecondary,
                            ),
                          ),
                          const SizedBox(height: 22),
                          Row(
                            children: [
                              if (!isForced)
                                Expanded(
                                  child: FolioTactileButton(
                                    label: isUpdate ? l10n.updateLaterButton : l10n.close,
                                    height: 46,
                                    variant: FolioButtonVariant.outlineHairline,
                                    onPressed: () => Navigator.pop(context),
                                  ),
                                ),
                              if (hasAction) ...[
                                if (!isForced) const SizedBox(width: 10),
                                Expanded(
                                  flex: isForced ? 1 : 2,
                                  child: FolioTactileButton(
                                    label: buttonText,
                                    leadingIcon: isUpdate ? Icons.download_rounded : null,
                                    height: 46,
                                    trailingArrow: !isUpdate,
                                    onPressed: () {
                                      if (!isForced) {
                                        Navigator.pop(context);
                                      }
                                      widget.onActionTap();
                                    },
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
                                "${folioUpper(context, l10n.popupPreview)} (${effectiveLang.toUpperCase()})",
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
                                  widget.isPreview ? "${folioUpper(context, l10n.popupPreview)} (${effectiveLang.toUpperCase()})" : folioUpper(context, l10n.popupAnnouncements),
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
                              folioUpper(context, l10n.popupAnnouncements),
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
