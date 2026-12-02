import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/web/web_info_dialog.dart';
import '../../../utils/web_url_helper.dart';

class WebFooter extends StatelessWidget {
  const WebFooter({super.key});

  void _openInfo(BuildContext context, int tabIndex, String path, String title) {
    WebUrlHelper.setTitle(title);
    WebUrlHelper.setUrl(path);
    WebInfoDialog.show(context, initialTab: tabIndex);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = CodexTokens.of(context);
    final isNarrow = MediaQuery.sizeOf(context).width < 720;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: t.surfaceCard,
        border: Border(top: BorderSide(color: t.borderSubtle)),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1440),
          child: Padding(
            padding: EdgeInsets.symmetric(
              vertical: 40,
              horizontal: isNarrow ? 20 : 48,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  runAlignment: WrapAlignment.start,
                  spacing: 32,
                  runSpacing: 24,
                  children: [
                    // Brand Column
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 420),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Image.asset('assets/images/logo.png', height: 32),
                              const SizedBox(width: 12),
                              Text(
                                l10n.appName,
                                style: GoogleFonts.outfit(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 0.5,
                                  color: t.textPrimary,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            l10n.hikayeleriniKesfetYazVe,
                            style: GoogleFonts.outfit(
                              color: t.textSecondary,
                              fontSize: 14,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Navigation Links Row
                    Wrap(
                      spacing: 24,
                      runSpacing: 12,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        _FooterInteractiveLink(
                          title: l10n.aboutUs,
                          onTap: () => _openInfo(context, 0, '/about', l10n.aboutUs),
                        ),
                        _FooterInteractiveLink(
                          title: l10n.rules,
                          onTap: () => _openInfo(context, 1, '/rules', l10n.rules),
                        ),
                        _FooterInteractiveLink(
                          title: l10n.privacyPolicyTitle,
                          onTap: () => _openInfo(context, 2, '/privacy', l10n.privacyPolicyTitle),
                        ),
                        _FooterInteractiveLink(
                          title: l10n.legalNotice,
                          onTap: () => _openInfo(context, 3, '/legal', l10n.legalNotice),
                        ),
                        _FooterInteractiveLink(
                          title: l10n.contact,
                          onTap: () => _openInfo(context, 4, '/contact', l10n.contact),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                Divider(color: t.borderSubtle),
                const SizedBox(height: 20),
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  spacing: 16,
                  runSpacing: 8,
                  children: [
                    Text(
                      l10n.str2026CodexTumHaklari,
                      style: GoogleFonts.outfit(
                        color: t.textSecondary,
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Text(
                      'v3.2.8 • 60 Languages',
                      style: GoogleFonts.outfit(
                        color: t.accentPrimary,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FooterInteractiveLink extends StatefulWidget {
  final String title;
  final VoidCallback onTap;

  const _FooterInteractiveLink({
    required this.title,
    required this.onTap,
  });

  @override
  State<_FooterInteractiveLink> createState() => _FooterInteractiveLinkState();
}

class _FooterInteractiveLinkState extends State<_FooterInteractiveLink> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final defaultColor = isDark ? Colors.grey[300] : Colors.grey[700];

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 150),
          style: GoogleFonts.outfit(
            color: _isHovered ? Colors.orange : defaultColor,
            fontWeight: _isHovered ? FontWeight.bold : FontWeight.w500,
            fontSize: 14.5,
            decoration: _isHovered ? TextDecoration.underline : TextDecoration.none,
            decorationColor: Colors.orange,
          ),
          child: Text(widget.title),
        ),
      ),
    );
  }
}
