import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../utils/web_url_helper.dart';

class WebInfoDialog extends StatefulWidget {
  final int initialTab; // 0: About, 1: Rules, 2: Privacy, 3: Legal, 4: Contact

  const WebInfoDialog({super.key, this.initialTab = 0});

  static String pathForTab(int tab) {
    switch (tab) {
      case 0:
        return '/about';
      case 1:
        return '/rules';
      case 2:
        return '/privacy';
      case 3:
        return '/legal';
      case 4:
        return '/contact';
      default:
        return '/about';
    }
  }

  static Future<void> show(BuildContext context, {int initialTab = 0}) {
    return showDialog(
      context: context,
      barrierDismissible: true,
      builder: (ctx) => WebInfoDialog(initialTab: initialTab),
    );
  }

  @override
  State<WebInfoDialog> createState() => _WebInfoDialogState();
}

class _WebInfoDialogState extends State<WebInfoDialog> {
  late int _selectedTab;

  @override
  void initState() {
    super.initState();
    _selectedTab = widget.initialTab;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        WebUrlHelper.setUrl(WebInfoDialog.pathForTab(_selectedTab));
      }
    });
  }

  void _selectTab(int index, AppLocalizations l10n) {
    setState(() => _selectedTab = index);
    final path = WebInfoDialog.pathForTab(index);
    WebUrlHelper.setUrl(path);
    final titles = [
      l10n.aboutUs,
      l10n.rules,
      l10n.privacyPolicyTitle,
      l10n.legalNotice,
      l10n.contact,
    ];
    if (index >= 0 && index < titles.length) {
      WebUrlHelper.setTitle(titles[index]);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isTr = l10n.localeName == 'tr';

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 40, vertical: 24),
      child: Center(
        child: Container(
          width: 960,
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.88,
          ),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF13141F) : Colors.white,
            borderRadius: BorderRadius.circular(28),
            border: Border.all(
              color: isDark ? Colors.white12 : Colors.black.withValues(alpha: 0.08),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: isDark ? 0.4 : 0.08),
                blurRadius: 36,
                offset: const Offset(0, 16),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(28),
            child: Column(
              children: [
                // 1. Header Bar
                _buildHeader(isDark, l10n),

                // 2. Navigation Pills Row
                _buildTabPills(isDark, l10n, isTr),

                // 3. Scrollable Detailed Content Area
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 24),
                    child: _buildTabContent(isDark, l10n, isTr),
                  ),
                ),

                // 4. Bottom Footer Action
                _buildBottomBar(isDark, l10n),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ==========================================
  // HEADER
  // ==========================================
  Widget _buildHeader(bool isDark, AppLocalizations l10n) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withValues(alpha: 0.02) : Colors.black.withValues(alpha: 0.02),
        border: Border(
          bottom: BorderSide(
            color: isDark ? Colors.white10 : Colors.black.withValues(alpha: 0.06),
          ),
        ),
      ),
      child: Row(
        children: [
          Image.asset('assets/images/logo.png', height: 28),
          const SizedBox(width: 12),
          Text(
            l10n.appName,
            style: GoogleFonts.outfit(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : Colors.black87,
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: Colors.orange.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              'INFORMATION HUB',
              style: GoogleFonts.outfit(
                fontSize: 10,
                fontWeight: FontWeight.w800,
                letterSpacing: 1,
                color: Colors.orange,
              ),
            ),
          ),
          const Spacer(),
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.close_rounded, size: 22),
            color: isDark ? Colors.white70 : Colors.black54,
            style: IconButton.styleFrom(
              backgroundColor: isDark ? Colors.white.withValues(alpha: 0.06) : Colors.black.withValues(alpha: 0.04),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // NAVIGATION PILLS
  // ==========================================
  Widget _buildTabPills(bool isDark, AppLocalizations l10n, bool isTr) {
    final tabs = [
      {'icon': Icons.info_outline_rounded, 'label': l10n.aboutUs},
      {'icon': Icons.rule_rounded, 'label': l10n.rules},
      {'icon': Icons.privacy_tip_outlined, 'label': l10n.privacyPolicyTitle},
      {'icon': Icons.gavel_rounded, 'label': l10n.legalNotice},
      {'icon': Icons.support_agent_rounded, 'label': l10n.contact},
    ];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withValues(alpha: 0.01) : Colors.grey.shade50,
        border: Border(
          bottom: BorderSide(
            color: isDark ? Colors.white10 : Colors.black.withValues(alpha: 0.06),
          ),
        ),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: List.generate(tabs.length, (index) {
            final isSelected = _selectedTab == index;
            final item = tabs[index];
            final label = item['label'] as String;
            final icon = item['icon'] as IconData;

            return Padding(
              padding: const EdgeInsets.only(right: 10),
              child: InkWell(
                onTap: () => _selectTab(index, l10n),
                borderRadius: BorderRadius.circular(14),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? Colors.orange
                        : (isDark ? Colors.white.withValues(alpha: 0.05) : Colors.white),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: isSelected
                          ? Colors.orange
                          : (isDark ? Colors.white10 : Colors.black12),
                    ),
                    boxShadow: [
                      if (isSelected)
                        BoxShadow(
                          color: Colors.orange.withValues(alpha: 0.35),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Icon(
                        icon,
                        size: 16,
                        color: isSelected
                            ? Colors.white
                            : (isDark ? Colors.white70 : Colors.black87),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        label,
                        style: GoogleFonts.outfit(
                          fontSize: 13,
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                          color: isSelected
                              ? Colors.white
                              : (isDark ? Colors.white70 : Colors.black87),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

  // ==========================================
  // TAB CONTENT BUILDER
  // ==========================================
  Widget _buildTabContent(bool isDark, AppLocalizations l10n, bool isTr) {
    switch (_selectedTab) {
      case 0:
        return _buildStyledTextSection(
          title: l10n.aboutUsTitle,
          content: l10n.aboutUsContent,
          icon: Icons.auto_stories_rounded,
          iconColor: Colors.orange,
          isDark: isDark,
        );
      case 1:
        return _buildStyledTextSection(
          title: l10n.communityRulesTitle,
          content: l10n.communityRulesContent,
          icon: Icons.rule_folder_rounded,
          iconColor: Colors.indigoAccent,
          isDark: isDark,
        );
      case 2:
        return _buildStyledTextSection(
          title: l10n.privacyPolicyTitle,
          content: l10n.privacyPolicyContent,
          icon: Icons.security_rounded,
          iconColor: Colors.green,
          isDark: isDark,
        );
      case 3:
        return _buildStyledTextSection(
          title: l10n.legalDisclosureTitle,
          content: l10n.legalDisclosureFullContent,
          icon: Icons.gavel_rounded,
          iconColor: Colors.deepOrange,
          isDark: isDark,
        );
      case 4:
        return _buildContactSection(isDark, l10n);
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildStyledTextSection({
    required String title,
    required String content,
    required IconData icon,
    required Color iconColor,
    required bool isDark,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: iconColor.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(icon, color: iconColor, size: 28),
            ),
            const SizedBox(width: 18),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.outfit(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      color: isDark ? Colors.white : Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Codex Official Platform Documentation',
                    style: GoogleFonts.outfit(fontSize: 13, color: Colors.grey),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: isDark ? Colors.white.withValues(alpha: 0.03) : Colors.grey.shade50,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isDark ? Colors.white10 : Colors.black.withValues(alpha: 0.06),
            ),
          ),
          child: SelectableText(
            content,
            style: GoogleFonts.outfit(
              fontSize: 14.5,
              height: 1.7,
              color: isDark ? Colors.white.withValues(alpha: 0.88) : Colors.black87,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildContactSection(bool isDark, AppLocalizations l10n) {
    const email = 'hello@codexstories.com';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blueAccent.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(Icons.support_agent_rounded, color: Colors.blueAccent, size: 28),
            ),
            const SizedBox(width: 18),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.contactUsTitle,
                    style: GoogleFonts.outfit(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      color: isDark ? Colors.white : Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '7/24 Destek & İletişim Kanalları',
                    style: GoogleFonts.outfit(fontSize: 13, color: Colors.grey),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),

        // Quick Email Card
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: isDark
                  ? [const Color(0xFF1E1B4B), const Color(0xFF13141F)]
                  : [const Color(0xFFEEF2FF), Colors.white],
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: Colors.indigoAccent.withValues(alpha: 0.3),
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: const BoxDecoration(
                  color: Colors.indigoAccent,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.mail_outline_rounded, color: Colors.white, size: 22),
              ),
              const SizedBox(width: 18),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Resmi E-Posta Destek Hattı',
                      style: GoogleFonts.outfit(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 2),
                    SelectableText(
                      email,
                      style: GoogleFonts.outfit(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Colors.orange,
                      ),
                    ),
                  ],
                ),
              ),
              ElevatedButton.icon(
                onPressed: () {
                  Clipboard.setData(const ClipboardData(text: email));
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("E-posta panoya kopyalandı! (hello@codexstories.com)"),
                      duration: Duration(seconds: 2),
                      backgroundColor: Colors.green,
                    ),
                  );
                },
                icon: const Icon(Icons.copy_rounded, size: 15),
                label: const Text('Kopyala'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  textStyle: GoogleFonts.outfit(fontSize: 13, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // Full Contact Info text
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: isDark ? Colors.white.withValues(alpha: 0.03) : Colors.grey.shade50,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isDark ? Colors.white10 : Colors.black.withValues(alpha: 0.06),
            ),
          ),
          child: SelectableText(
            l10n.contactUsContent,
            style: GoogleFonts.outfit(
              fontSize: 14.5,
              height: 1.7,
              color: isDark ? Colors.white.withValues(alpha: 0.88) : Colors.black87,
            ),
          ),
        ),
      ],
    );
  }

  // ==========================================
  // BOTTOM BAR
  // ==========================================
  Widget _buildBottomBar(bool isDark, AppLocalizations l10n) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withValues(alpha: 0.02) : Colors.grey.shade100,
        border: Border(
          top: BorderSide(
            color: isDark ? Colors.white10 : Colors.black.withValues(alpha: 0.06),
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            l10n.str2026CodexTumHaklari,
            style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              textStyle: GoogleFonts.outfit(fontSize: 13, fontWeight: FontWeight.bold),
            ),
            child: Text(l10n.close.toUpperCase()),
          ),
        ],
      ),
    );
  }
}
