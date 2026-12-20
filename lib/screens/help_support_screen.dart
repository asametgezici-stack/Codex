import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart' show kIsWeb, defaultTargetPlatform, TargetPlatform;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../services/app_version_service.dart';
import '../services/support_service.dart';
import '../theme/mobile_folio_theme.dart';
import '../utils/codex_links.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
import 'live_support_chat_screen.dart';

class _FaqEntry {
  final String category;
  final String question;
  final String answer;
  const _FaqEntry(this.category, this.question, this.answer);
}

class HelpSupportScreen extends StatefulWidget {
  final int initialTabIndex;
  const HelpSupportScreen({super.key, this.initialTabIndex = 0});

  @override
  State<HelpSupportScreen> createState() => _HelpSupportScreenState();
}

class _HelpSupportScreenState extends State<HelpSupportScreen> {
  static const String _supportEmail = 'hello@codexstories.com';

  final _supportService = SupportService();
  final _searchCtrl = TextEditingController();

  int _activeTab = 0; // 0: Knowledge Base, 1: My Tickets
  String _selectedFaqCategory = 'all';
  String _searchQuery = '';
  String _versionLabel = '';
  bool _loadingTickets = false;
  List<Map<String, dynamic>> _myTickets = [];

  @override
  void initState() {
    super.initState();
    _activeTab = widget.initialTabIndex.clamp(0, 1);
    _loadMetaAndTickets();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _loadMetaAndTickets() async {
    AppVersionService.instance.load().then((info) {
      if (mounted) setState(() => _versionLabel = info.shortLabel);
    });
    await _refreshTickets();
  }

  Future<void> _refreshTickets() async {
    if (FirebaseAuth.instance.currentUser == null) return;
    if (mounted) setState(() => _loadingTickets = true);
    try {
      final list = await _supportService.fetchMyTickets();
      if (mounted) {
        setState(() {
          _myTickets = list;
          _loadingTickets = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _loadingTickets = false);
    }
  }

  Map<String, dynamic>? get _activeTicket {
    for (final tk in _myTickets) {
      if (kActiveTicketStatuses.contains((tk['status'] ?? '').toString())) {
        return tk;
      }
    }
    return null;
  }

  List<_FaqEntry> _buildAllFaqs(AppLocalizations l10n) {
    final isApple = !kIsWeb &&
        (defaultTargetPlatform == TargetPlatform.iOS ||
            defaultTargetPlatform == TargetPlatform.macOS);
    final storeLabel = isApple ? 'Apple App Store' : 'Google Play';
    return [
        // Reading & Library
        _FaqEntry('reading', l10n.helpFaq01Q, l10n.helpFaq01A),
        _FaqEntry('reading', l10n.helpFaq02Q, l10n.helpFaq02A),
        _FaqEntry('reading', l10n.helpFaq03Q, l10n.helpFaq03A),
        _FaqEntry('reading', l10n.helpFaq04Q, l10n.helpFaq04A),
        _FaqEntry('reading', l10n.helpFaq13Q, l10n.helpFaq13A),
        _FaqEntry('reading', l10n.helpFaq14Q, l10n.helpFaq14A),
        _FaqEntry('reading', l10n.helpFaq15Q, l10n.helpFaq15A),
        _FaqEntry('reading', l10n.helpFaq20Q, l10n.helpFaq20A),
        // Writing & Studio
        _FaqEntry('writing', l10n.helpFaq05Q, l10n.helpFaq05A),
        _FaqEntry('writing', l10n.helpFaq06Q, l10n.helpFaq06A),
        _FaqEntry('writing', l10n.helpFaq08Q, l10n.helpFaq08A),
        _FaqEntry('writing', l10n.helpV2NewFaqCoAuthorQ, l10n.helpV2NewFaqCoAuthorA),
        // Audio & Interactive
        _FaqEntry('audio_interactive', l10n.helpV2NewFaqInteractiveQ, l10n.helpV2NewFaqInteractiveA),
        _FaqEntry('audio_interactive', l10n.helpV2NewFaqAudioStudioQ, l10n.helpV2NewFaqAudioStudioA),
        _FaqEntry('audio_interactive', l10n.helpFaq07Q, l10n.helpFaq07A),
        _FaqEntry('audio_interactive', l10n.helpFaq16Q, l10n.helpFaq16A),
        _FaqEntry('audio_interactive', l10n.helpFaq17Q, l10n.helpFaq17A),
        // Coins & Payouts
        _FaqEntry('monetization', l10n.helpFaq09Q, l10n.helpFaq09A(storeLabel)),
        _FaqEntry('monetization', l10n.helpFaq10Q, l10n.helpFaq10A),
        _FaqEntry('monetization', l10n.helpFaq11Q, l10n.helpFaq11A),
        _FaqEntry('monetization', l10n.helpFaq12Q, l10n.helpFaq12A),
        _FaqEntry('monetization', l10n.helpFaq24Q, l10n.helpFaq24A(storeLabel)),
        _FaqEntry('monetization', l10n.helpV2NewFaqWriterSubQ, l10n.helpV2NewFaqWriterSubA),
        // Account & 13-17 Safety
        _FaqEntry('account_safety', l10n.helpV2NewFaqMinorSafetyQ, l10n.helpV2NewFaqMinorSafetyA),
        _FaqEntry('account_safety', l10n.helpFaq25Q, l10n.helpFaq25A),
        _FaqEntry('account_safety', l10n.helpFaq26Q, l10n.helpFaq26A),
        _FaqEntry('account_safety', l10n.helpFaq27Q, l10n.helpFaq27A),
        _FaqEntry('account_safety', l10n.helpFaq29Q, l10n.helpFaq29A),
        _FaqEntry('account_safety', l10n.helpFaq30Q, l10n.helpFaq30A),
        // Clubs & Community
        _FaqEntry('community', l10n.helpV2NewFaqBookClubsQ, l10n.helpV2NewFaqBookClubsA),
        _FaqEntry('community', l10n.helpFaq18Q, l10n.helpFaq18A),
        _FaqEntry('community', l10n.helpFaq19Q, l10n.helpFaq19A),
        _FaqEntry('community', l10n.helpFaq21Q, l10n.helpFaq21A),
        _FaqEntry('community', l10n.helpFaq22Q, l10n.helpFaq22A),
        // Technical & Moderation
        _FaqEntry('technical', l10n.helpFaq23Q, l10n.helpFaq23A),
        _FaqEntry('technical', l10n.helpFaq28Q, l10n.helpFaq28A),
      ];
  }

  Future<void> _openLiveSupportLauncher() async {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    if (FirebaseAuth.instance.currentUser == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.loginRequired)),
      );
      return;
    }

    final existing = _activeTicket;
    if (existing != null) {
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => LiveSupportChatScreen(ticketId: existing['id'].toString()),
        ),
      );
      await _refreshTickets();
      return;
    }

    String chosenCategory = 'general';
    final subjectCtrl = TextEditingController();
    final msgCtrl = TextEditingController();
    bool submitting = false;

    final createdTicketId = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: t.surfaceCard,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (context, setSheetState) => Padding(
          padding: EdgeInsets.fromLTRB(
            20,
            16,
            20,
            MediaQuery.of(context).viewInsets.bottom + 24,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: t.borderSubtle,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  l10n.liveSupportTitle,
                  style: FolioTypography.display(
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                    color: t.inkPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.liveSupportSubtitle,
                  style: FolioTypography.body(fontSize: 12.5, color: t.inkSecondary),
                ),
                const SizedBox(height: 14),
                Text(
                  l10n.liveSupportSelectCategory,
                  style: FolioTypography.mono(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: t.signalCoral,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: kSupportCategories.map((cat) {
                    final selected = chosenCategory == cat;
                    return GestureDetector(
                      onTap: () => setSheetState(() => chosenCategory = cat),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 11,
                          vertical: 7,
                        ),
                        decoration: BoxDecoration(
                          color: selected
                              ? t.signalCoral.withValues(alpha: 0.16)
                              : t.surfaceElevated,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: selected ? t.signalCoral : t.borderSubtle,
                          ),
                        ),
                        child: Text(
                          supportCategoryLabel(cat, l10n),
                          style: FolioTypography.body(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: selected ? t.signalCoral : t.inkPrimary,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: subjectCtrl,
                  maxLength: 200,
                  decoration: InputDecoration(
                    hintText: l10n.settingsV2SupportSubjectHint,
                    counterText: '',
                    filled: true,
                    fillColor: t.surfaceElevated,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: t.borderSubtle),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: msgCtrl,
                  keyboardType: TextInputType.multiline,
                  minLines: 4,
                  maxLines: 8,
                  maxLength: 15000,
                  decoration: InputDecoration(
                    hintText: l10n.settingsV2SupportMessageHint,
                    filled: true,
                    fillColor: t.surfaceElevated,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: t.borderSubtle),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: submitting
                        ? null
                        : () async {
                            final msg = msgCtrl.text.trim();
                            if (msg.length < 3) return;
                            setSheetState(() => submitting = true);
                            try {
                              final res = await _supportService.createTicket(
                                category: chosenCategory,
                                subject: subjectCtrl.text.trim().isEmpty
                                    ? supportCategoryLabel(chosenCategory, l10n)
                                    : subjectCtrl.text.trim(),
                                message: msg,
                                appVersion: _versionLabel,
                              );
                              if (ctx.mounted) {
                                Navigator.pop(ctx, res['ticketId']?.toString());
                              }
                            } catch (e) {
                              setSheetState(() => submitting = false);
                              if (mounted) {
                                ScaffoldMessenger.of(this.context).showSnackBar(
                                  SnackBar(
                                    content: Text(e.toString()),
                                    backgroundColor: t.statusDanger,
                                  ),
                                );
                              }
                            }
                          },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: t.signalCoral,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    icon: submitting
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Icon(Icons.support_agent_rounded),
                    label: Text(l10n.liveSupportStartBtn),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    subjectCtrl.dispose();
    msgCtrl.dispose();

    if (createdTicketId != null && createdTicketId.isNotEmpty && mounted) {
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => LiveSupportChatScreen(ticketId: createdTicketId),
        ),
      );
      await _refreshTickets();
    }
  }

  Future<void> _copyEmail() async {
    await Clipboard.setData(const ClipboardData(text: _supportEmail));
    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${l10n.copied}: $_supportEmail')),
    );
  }

  Future<void> _sendEmail() async {
    final uri = Uri(
      scheme: 'mailto',
      path: _supportEmail,
      query: 'subject=Codex Support',
    );
    try {
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri);
        return;
      }
    } catch (_) {}
    await _copyEmail();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final allFaqs = _buildAllFaqs(l10n);
    final q = _searchQuery.trim().toLowerCase();
    final filteredFaqs = allFaqs.where((f) {
      if (_selectedFaqCategory != 'all' && f.category != _selectedFaqCategory) {
        return false;
      }
      if (q.isEmpty) return true;
      return f.question.toLowerCase().contains(q) ||
          f.answer.toLowerCase().contains(q);
    }).toList();

    final faqCats = <(String, String)>[
      ('all', l10n.helpV2CatAll),
      ('reading', l10n.helpV2CatReading),
      ('writing', l10n.helpV2CatWriting),
      ('audio_interactive', l10n.helpV2CatAudioInteractive),
      ('monetization', l10n.helpV2CatMonetization),
      ('account_safety', l10n.helpV2CatAccountSafety),
      ('community', l10n.helpV2CatCommunity),
      ('technical', l10n.helpV2CatTechnical),
    ];

    final activeTicket = _activeTicket;

    return Scaffold(
      backgroundColor: t.bgCanvas,
      appBar: AppBar(
        backgroundColor: t.bgCanvas,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.only(left: 12, top: 8, bottom: 8),
          child: FolioIconButton(
            icon: Icons.arrow_back_rounded,
            size: 40,
            onPressed: () => Navigator.pop(context),
          ),
        ),
        title: FolioMonoBadge(
          label: l10n.helpV2Badge,
          backgroundColor: t.surfaceElevated,
          textColor: t.inkPrimary,
          borderColor: t.borderSubtle,
          fontSize: 12,
        ),
      ),
      body: RefreshIndicator(
        color: t.signalCoral,
        onRefresh: _refreshTickets,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 48),
          physics: const AlwaysScrollableScrollPhysics(
            parent: BouncingScrollPhysics(),
          ),
          children: [
            // Nocturnal Literary Live Support Hero Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: t.contrastBlock,
                borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
                border: Border.all(color: t.signalCoral.withValues(alpha: 0.35)),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    t.contrastBlock,
                    Color.lerp(t.contrastBlock, t.signalCoral, 0.10) ??
                        t.contrastBlock,
                  ],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.support_agent_rounded,
                          color: t.signalCoral, size: 22),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          l10n.helpV2Headline,
                          style: FolioTypography.display(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: t.contrastInk,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    activeTicket != null
                        ? l10n.liveSupportActiveBanner
                        : l10n.liveSupportSubtitle,
                    style: FolioTypography.body(
                      fontSize: 12.5,
                      color: t.contrastInk.withValues(alpha: 0.78),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      ElevatedButton.icon(
                        onPressed: _openLiveSupportLauncher,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: t.signalCoral,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        icon: Icon(
                          activeTicket != null
                              ? Icons.chat_rounded
                              : Icons.headset_mic_rounded,
                          size: 17,
                        ),
                        label: Text(
                          activeTicket != null
                              ? l10n.liveSupportOpenChatBtn
                              : l10n.liveSupportStartBtn,
                        ),
                      ),
                      OutlinedButton.icon(
                        onPressed: _sendEmail,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: t.contrastInk,
                          side: BorderSide(
                            color: t.contrastInk.withValues(alpha: 0.25),
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        icon: const Icon(Icons.mail_outline_rounded, size: 16),
                        label: Text(l10n.settingsV2CopyEmailBtn),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Segmented Tabs: Knowledge Base vs My Tickets
            Row(
              children: [
                Expanded(
                  child: _segmentTab(
                    index: 0,
                    label: '${l10n.liveSupportFaqTab} (${allFaqs.length})',
                    icon: Icons.menu_book_rounded,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _segmentTab(
                    index: 1,
                    label: '${l10n.liveSupportMyTicketsTab} (${_myTickets.length})',
                    icon: Icons.confirmation_number_outlined,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),

            if (_activeTab == 0) ...[
              // Live Search Bar
              TextField(
                controller: _searchCtrl,
                onChanged: (v) => setState(() => _searchQuery = v),
                style: FolioTypography.body(fontSize: 13.5, color: t.inkPrimary),
                decoration: InputDecoration(
                  hintText: l10n.helpV2SearchPlaceholder,
                  hintStyle:
                      FolioTypography.body(fontSize: 13, color: t.inkMuted),
                  prefixIcon:
                      Icon(Icons.search_rounded, size: 18, color: t.inkMuted),
                  suffixIcon: _searchQuery.isNotEmpty
                      ? IconButton(
                          icon: Icon(Icons.close_rounded,
                              size: 17, color: t.inkMuted),
                          onPressed: () {
                            _searchCtrl.clear();
                            setState(() => _searchQuery = '');
                          },
                        )
                      : null,
                  filled: true,
                  fillColor: t.surfaceCard,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(color: t.borderSubtle),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(color: t.borderSubtle),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(color: t.signalCoral),
                  ),
                ),
              ),
              const SizedBox(height: 10),

              // 7 Category Chips
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                child: Row(
                  children: faqCats.map((entry) {
                    final (catId, catLabel) = entry;
                    final selected = _selectedFaqCategory == catId;
                    return Padding(
                      padding: const EdgeInsets.only(right: 6),
                      child: GestureDetector(
                        onTap: () =>
                            setState(() => _selectedFaqCategory = catId),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 7,
                          ),
                          decoration: BoxDecoration(
                            color: selected
                                ? t.signalCoral.withValues(alpha: 0.16)
                                : t.surfaceCard,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: selected ? t.signalCoral : t.borderSubtle,
                            ),
                          ),
                          child: Text(
                            catLabel,
                            style: FolioTypography.body(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: selected ? t.signalCoral : t.inkSecondary,
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 14),

              // Categorized Accordion FAQ List
              for (final faq in filteredFaqs)
                Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(
                    color: t.surfaceCard,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: t.borderSubtle),
                  ),
                  child: Theme(
                    data: Theme.of(context)
                        .copyWith(dividerColor: Colors.transparent),
                    child: ExpansionTile(
                      tilePadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 2,
                      ),
                      childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                      title: Text(
                        faq.question,
                        style: FolioTypography.display(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: t.inkPrimary,
                        ),
                      ),
                      children: [
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            faq.answer,
                            style: FolioTypography.body(
                              fontSize: 13,
                              height: 1.55,
                              color: t.inkSecondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ] else ...[
              // My Support Tickets List
              if (_loadingTickets)
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Center(
                    child: CircularProgressIndicator(color: t.signalCoral),
                  ),
                )
              else if (_myTickets.isEmpty)
                Container(
                  padding: const EdgeInsets.all(28),
                  decoration: BoxDecoration(
                    color: t.surfaceCard,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: t.borderSubtle),
                  ),
                  child: Column(
                    children: [
                      Icon(Icons.support_agent_rounded,
                          size: 42, color: t.inkMuted),
                      const SizedBox(height: 10),
                      Text(
                        l10n.liveSupportEmptyTickets,
                        style: FolioTypography.body(
                          fontSize: 13.5,
                          color: t.inkSecondary,
                        ),
                      ),
                    ],
                  ),
                )
              else
                for (final tk in _myTickets)
                  Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    decoration: BoxDecoration(
                      color: t.surfaceCard,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: kActiveTicketStatuses
                                .contains((tk['status'] ?? '').toString())
                            ? t.signalCoral.withValues(alpha: 0.45)
                            : t.borderSubtle,
                      ),
                    ),
                    child: ListTile(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => LiveSupportChatScreen(
                            ticketId: tk['id'].toString(),
                          ),
                        ),
                      ).then((_) => _refreshTickets()),
                      leading: CircleAvatar(
                        backgroundColor: t.signalCoral.withValues(alpha: 0.14),
                        child: Icon(Icons.headset_mic_rounded,
                            color: t.signalCoral, size: 19),
                      ),
                      title: Text(
                        (tk['subject'] ?? l10n.liveSupportTitle).toString(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: FolioTypography.display(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: t.inkPrimary,
                        ),
                      ),
                      subtitle: Text(
                        '${supportCategoryLabel((tk['category'] ?? 'general').toString(), l10n)} · ${supportStatusLabel((tk['status'] ?? 'waiting').toString(), l10n)}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: FolioTypography.mono(
                          fontSize: 10.5,
                          color: t.inkMuted,
                        ),
                      ),
                      trailing: const Icon(
                        Icons.arrow_forward_ios_rounded,
                        size: 14,
                      ),
                    ),
                  ),
            ],

            const SizedBox(height: 20),
            Center(
              child: GestureDetector(
                onTap: () => CodexLinks.openExternal(CodexLinks.baseUrl),
                child: Text(
                  '${CodexLinks.domain}${_versionLabel.isNotEmpty ? ' · $_versionLabel' : ''}',
                  style: FolioTypography.mono(
                    fontSize: 11,
                    color: t.inkMuted,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _segmentTab({
    required int index,
    required String label,
    required IconData icon,
  }) {
    final t = context.folio;
    final active = _activeTab == index;
    return GestureDetector(
      onTap: () {
        setState(() => _activeTab = index);
        if (index == 1) _refreshTickets();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 12),
        decoration: BoxDecoration(
          color: active ? t.contrastBlock : t.surfaceCard,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: active ? t.signalCoral.withValues(alpha: 0.5) : t.borderSubtle,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 16,
              color: active ? t.signalCoral : t.inkMuted,
            ),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: FolioTypography.body(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: active ? t.contrastInk : t.inkSecondary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
