import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../services/support_service.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/mobile/folio_buttons.dart';

class LiveSupportChatScreen extends StatefulWidget {
  final String ticketId;
  final bool isStaffMode;

  const LiveSupportChatScreen({
    super.key,
    required this.ticketId,
    this.isStaffMode = false,
  });

  @override
  State<LiveSupportChatScreen> createState() => _LiveSupportChatScreenState();
}

class _LiveSupportChatScreenState extends State<LiveSupportChatScreen> {
  final _service = SupportService();
  final _msgCtrl = TextEditingController();
  final _scrollCtrl = ScrollController();

  bool _sending = false;
  bool _closing = false;
  bool _claiming = false;
  bool _loadingContext = false;
  int _selectedRating = 0;
  bool _submittingRating = false;
  bool _internalNoteMode = false;
  List<Map<String, dynamic>> _internalNotes = const [];
  Future<List<QueryDocumentSnapshot<Map<String, dynamic>>>>? _closedMsgsFuture;

  @override
  void initState() {
    super.initState();
    if (widget.isStaffMode) {
      _loadInternalNotes();
    }
  }

  Future<void> _loadInternalNotes() async {
    final notes = await _service.fetchInternalNotes(widget.ticketId);
    if (mounted) setState(() => _internalNotes = notes);
  }

  @override
  void dispose() {
    _msgCtrl.dispose();
    _scrollCtrl.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final text = _msgCtrl.text.trim();
    if (text.isEmpty || _sending) return;
    setState(() => _sending = true);
    try {
      await _service.sendMessage(
        ticketId: widget.ticketId,
        text: text,
        isInternalNote: widget.isStaffMode && _internalNoteMode,
      );
      _msgCtrl.clear();
      if (widget.isStaffMode && _internalNoteMode) {
        _loadInternalNotes();
      }
      Future.delayed(const Duration(milliseconds: 120), () {
        if (_scrollCtrl.hasClients) {
          _scrollCtrl.animateTo(
            _scrollCtrl.position.maxScrollExtent + 120,
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOut,
          );
        }
      });
    } catch (e) {
      if (!mounted) return;
      final l10n = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.errorOccurred(e.toString())),
          backgroundColor: context.folio.statusDanger,
        ),
      );
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  Future<void> _claim() async {
    if (_claiming) return;
    setState(() => _claiming = true);
    try {
      await _service.claimTicket(widget.ticketId);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
          backgroundColor: context.folio.statusDanger,
        ),
      );
    } finally {
      if (mounted) setState(() => _claiming = false);
    }
  }

  Future<void> _closeTicket() async {
    if (_closing) return;
    setState(() => _closing = true);
    try {
      await _service.closeTicket(ticketId: widget.ticketId);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
          backgroundColor: context.folio.statusDanger,
        ),
      );
    } finally {
      if (mounted) setState(() => _closing = false);
    }
  }

  Future<void> _openScopedDiagnostics() async {
    if (_loadingContext) return;
    setState(() => _loadingContext = true);
    try {
      final ctx = await _service.getScopedTicketContext(widget.ticketId);
      if (!mounted) return;
      _showContextBottomSheet(ctx);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
          backgroundColor: context.folio.statusDanger,
        ),
      );
    } finally {
      if (mounted) setState(() => _loadingContext = false);
    }
  }

  void _showContextBottomSheet(Map<String, dynamic> ctx) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final profile = Map<String, dynamic>.from((ctx['profile'] as Map?) ?? {});
    final account =
        Map<String, dynamic>.from((ctx['accountDiagnostics'] as Map?) ?? {});
    final finance =
        Map<String, dynamic>.from((ctx['financeDiagnostics'] as Map?) ?? {});
    final mod =
        Map<String, dynamic>.from((ctx['moderationDiagnostics'] as Map?) ?? {});
    final tech =
        Map<String, dynamic>.from((ctx['technicalDiagnostics'] as Map?) ?? {});

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: t.surfaceCard,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => DraggableScrollableSheet(
        initialChildSize: 0.72,
        minChildSize: 0.45,
        maxChildSize: 0.92,
        expand: false,
        builder: (_, sc) => ListView(
          controller: sc,
          padding: const EdgeInsets.all(20),
          children: [
            Row(
              children: [
                Icon(Icons.verified_user_rounded, color: t.signalCoral),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.adminV2InspectRequester,
                    style: FolioTypography.display(
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                      color: t.inkPrimary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: t.signalCoral.withValues(alpha: 0.10),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: t.signalCoral.withValues(alpha: 0.3)),
              ),
              child: Text(
                l10n.adminV2ScopedPrivacyNote,
                style: FolioTypography.body(fontSize: 11.5, color: t.inkPrimary),
              ),
            ),
            const SizedBox(height: 14),
            _kvTile('UID', (ctx['userId'] ?? '').toString(), t),
            _kvTile('Name', (profile['name'] ?? '').toString(), t),
            _kvTile('Username', (profile['username'] ?? '').toString(), t),
            _kvTile('Age Tier', (profile['ageTier'] ?? '').toString(), t),
            _kvTile('Banned', '${profile['isBanned'] == true}', t),
            _kvTile('Premium', '${profile['isPremium'] == true}', t),
            _kvTile('Stories / Followers',
                '${profile['publishedStories'] ?? 0} / ${profile['followers'] ?? 0}', t),
            if (account.isNotEmpty) ...[
              const Divider(height: 22),
              _kvTile('Email (Masked)', '${account['emailMasked'] ?? ''}', t),
              _kvTile('Email Verified', '${account['emailVerified'] ?? false}', t),
              _kvTile('DM Policy', '${account['dmPolicy'] ?? ''}', t),
              _kvTile('Platform', '${account['platform'] ?? ''} ${account['appVersion'] ?? ''}', t),
            ],
            if (finance.isNotEmpty) ...[
              const Divider(height: 22),
              _kvTile('Codex Coins', '${finance['codexCoins'] ?? 0}', t),
              _kvTile('Bonus Coins', '${finance['bonusCoins'] ?? 0}', t),
              _kvTile('Earned Coins', '${finance['earnedCoins'] ?? 0}', t),
              _kvTile('Pending Withdrawal TL',
                  '${finance['pendingWithdrawalTL'] ?? 0}', t),
              _kvTile('Premium Expiry', '${finance['premiumExpiryDate'] ?? '—'}', t),
              ..._buildDiagListSection('Active Subscriptions', finance['activeSubscriptions'], t),
              ..._buildDiagListSection('Recent Purchases', finance['recentPurchases'], t),
              ..._buildDiagListSection('Recent Transactions', finance['recentTransactions'], t),
              ..._buildDiagListSection('Recent Withdrawals (Masked IBAN)', finance['recentWithdrawals'], t),
            ],
            if (mod.isNotEmpty) ...[
              const Divider(height: 22),
              _kvTile('Banned Until', '${mod['bannedUntil'] ?? '—'}', t),
              _kvTile('Reports Against / Filed',
                  '${mod['reportsAgainstCount'] ?? 0} / ${mod['reportsFiledCount'] ?? 0}', t),
              ..._buildDiagListSection('Author Stories', mod['stories'], t),
              ..._buildDiagListSection('Reports Against User', mod['recentReports'], t),
              ..._buildDiagListSection('Reports Filed By User', mod['filedReports'], t),
            ],
            if (tech.isNotEmpty) ...[
              const Divider(height: 22),
              _kvTile('Platform', '${tech['platform'] ?? ''}', t),
              _kvTile('FCM Push Active', '${tech['hasFcmToken'] ?? false}', t),
              _kvTile('Device Language', '${tech['deviceLanguage'] ?? ''}', t),
              _kvTile('Streaks (R / W)',
                  '${tech['readingStreak'] ?? 0} / ${tech['writingStreak'] ?? 0}', t),
              _kvTile('Total Authored Chapters', '${tech['totalAuthoredChapters'] ?? 0}', t),
              ..._buildDiagListSection('Joined Book Clubs', tech['joinedClubs'], t),
              ..._buildDiagListSection('Previous Tickets', tech['previousTickets'], t),
            ],
          ],
        ),
      ),
    );
  }

  List<Widget> _buildDiagListSection(String title, dynamic rawList, FolioTokens t) {
    final items = rawList is List ? rawList : const [];
    if (items.isEmpty) return const [];
    return [
      const SizedBox(height: 8),
      Text(
        '$title (${items.length})',
        style: FolioTypography.mono(
          fontSize: 10.5,
          fontWeight: FontWeight.w800,
          color: t.signalCoral,
        ),
      ),
      const SizedBox(height: 4),
      ...items.take(10).map((item) {
        final summary = item is Map
            ? item.entries
                .where((e) => e.value != null && e.value.toString().isNotEmpty)
                .map((e) => '${e.key}: ${e.value}')
                .join(' · ')
            : item.toString();
        return Container(
          width: double.infinity,
          margin: const EdgeInsets.only(bottom: 4),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: t.surfaceElevated,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: t.borderSubtle, width: FolioMetrics.hairline),
          ),
          child: Text(
            summary,
            style: FolioTypography.mono(fontSize: 10.5, color: t.inkPrimary),
          ),
        );
      }),
    ];
  }

  Widget _kvTile(String k, String v, FolioTokens t) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 130,
            child: Text(
              k,
              style: FolioTypography.mono(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: t.inkMuted,
              ),
            ),
          ),
          Expanded(
            child: Text(
              v.isEmpty ? '—' : v,
              style: FolioTypography.body(fontSize: 13, color: t.inkPrimary),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showTransferDialog(String currentCat) async {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final chosen = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: t.surfaceCard,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (ctx) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              l10n.adminV2TransferTicket,
              style: FolioTypography.display(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: t.inkPrimary,
              ),
            ),
            const SizedBox(height: 10),
            for (final cat in kSupportCategories)
              if (cat != currentCat)
                ListTile(
                  title: Text(supportCategoryLabel(cat, l10n)),
                  trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 14),
                  onTap: () => Navigator.pop(ctx, cat),
                ),
          ],
        ),
      ),
    );
    if (chosen != null) {
      await _service.transferTicket(
        ticketId: widget.ticketId,
        targetCategory: chosen,
      );
    }
  }

  Future<void> _submitRating(int stars) async {
    if (_submittingRating) return;
    setState(() {
      _selectedRating = stars;
      _submittingRating = true;
    });
    try {
      await _service.rateTicket(ticketId: widget.ticketId, rating: stars);
    } finally {
      if (mounted) setState(() => _submittingRating = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final myUid = FirebaseAuth.instance.currentUser?.uid ?? '';

    return StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
      stream: _service.streamTicket(widget.ticketId),
      builder: (context, ticketSnap) {
        final ticket = ticketSnap.data?.data() ?? const <String, dynamic>{};
        final status = (ticket['status'] ?? 'waiting').toString();
        final category = (ticket['category'] ?? 'general').toString();
        final subject = (ticket['subject'] ?? l10n.liveSupportTitle).toString();
        final assignedAdminId = (ticket['assignedAdminId'] ?? '').toString();
        final assignedAdminName = (ticket['assignedAdminName'] ?? '').toString();
        final isActive = kActiveTicketStatuses.contains(status);
        final existingRating = (ticket['rating'] as num?)?.toInt() ?? 0;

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
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  subject,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: FolioTypography.display(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: t.inkPrimary,
                  ),
                ),
                Text(
                  '${supportCategoryLabel(category, l10n)} · ${supportStatusLabel(status, l10n)}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: FolioTypography.mono(
                    fontSize: 10.5,
                    color: t.signalCoral,
                  ),
                ),
              ],
            ),
            actions: [
              if (widget.isStaffMode && isActive)
                IconButton(
                  tooltip: l10n.adminV2InspectRequester,
                  icon: _loadingContext
                      ? SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: t.signalCoral,
                          ),
                        )
                      : Icon(Icons.person_search_rounded, color: t.signalCoral),
                  onPressed: _openScopedDiagnostics,
                ),
              if (widget.isStaffMode && isActive)
                IconButton(
                  tooltip: l10n.adminV2TransferTicket,
                  icon: Icon(Icons.swap_horiz_rounded, color: t.inkPrimary),
                  onPressed: () => _showTransferDialog(category),
                ),
              if (isActive)
                IconButton(
                  tooltip: widget.isStaffMode
                      ? l10n.adminV2ResolveTicket
                      : l10n.liveSupportCloseTicketBtn,
                  icon: Icon(Icons.check_circle_outline_rounded,
                      color: t.statusDanger),
                  onPressed: _closing ? null : _closeTicket,
                ),
            ],
          ),
          body: Column(
            children: [
              // Staff Claim Bar if waiting
              if (widget.isStaffMode &&
                  isActive &&
                  assignedAdminId != myUid)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  color: t.contrastBlock,
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          assignedAdminId.isEmpty
                              ? l10n.liveSupportStatusWaiting
                              : assignedAdminName,
                          style: FolioTypography.body(
                            fontSize: 12.5,
                            color: t.contrastInk,
                          ),
                        ),
                      ),
                      ElevatedButton(
                        onPressed: _claiming ? null : _claim,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: t.signalCoral,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 8,
                          ),
                        ),
                        child: Text(l10n.adminV2ClaimTicket),
                      ),
                    ],
                  ),
                ),

              // Message Stream (live ONLY while active; one-shot Future when closed/resolved to stop billing)
              Expanded(
                child: !isActive
                    ? FutureBuilder<List<QueryDocumentSnapshot<Map<String, dynamic>>>>(
                        future: _closedMsgsFuture ??=
                            _service.fetchMessagesOnce(widget.ticketId),
                        builder: (context, msgSnap) {
                          if (!msgSnap.hasData) {
                            return Center(
                              child: CircularProgressIndicator(color: t.signalCoral),
                            );
                          }
                          final docs = msgSnap.data!;
                          return ListView.builder(
                            controller: _scrollCtrl,
                            padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                            itemCount: docs.length,
                            itemBuilder: (_, idx) {
                              final m = docs[idx].data();
                              final role = (m['senderRole'] ?? 'user').toString();
                              final senderId = (m['senderId'] ?? '').toString();
                              final senderName = (m['senderName'] ?? '').toString();
                              final text = (m['text'] ?? '').toString();
                              if (role == 'system') {
                                return Center(
                                  child: Container(
                                    margin: const EdgeInsets.symmetric(vertical: 6),
                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                                    decoration: BoxDecoration(
                                      color: t.surfaceElevated,
                                      borderRadius: BorderRadius.circular(99),
                                    ),
                                    child: Text(
                                      text,
                                      style: FolioTypography.mono(fontSize: 10.5, color: t.inkMuted),
                                    ),
                                  ),
                                );
                              }
                              final isMine = senderId == myUid;
                              return Align(
                                alignment: isMine ? Alignment.centerRight : Alignment.centerLeft,
                                child: Container(
                                  margin: const EdgeInsets.only(bottom: 8),
                                  padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
                                  constraints: BoxConstraints(
                                      maxWidth: MediaQuery.of(context).size.width * 0.78),
                                  decoration: BoxDecoration(
                                    color: isMine ? t.signalCoral : t.surfaceCard,
                                    borderRadius: BorderRadius.circular(14),
                                    border: isMine ? null : Border.all(color: t.borderSubtle),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        senderName,
                                        style: FolioTypography.mono(
                                          fontSize: 9.5,
                                          color: isMine ? Colors.white70 : t.inkMuted,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      SelectableText(
                                        text,
                                        style: FolioTypography.body(
                                          fontSize: 13.5,
                                          height: 1.45,
                                          color: isMine ? Colors.white : t.inkPrimary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      )
                    : StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                  stream: _service.streamMessages(widget.ticketId),
                  builder: (context, msgSnap) {
                    if (!msgSnap.hasData) {
                      return Center(
                        child: CircularProgressIndicator(color: t.signalCoral),
                      );
                    }
                    final docs = msgSnap.data!.docs;
                    return ListView.builder(
                      controller: _scrollCtrl,
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                      itemCount: docs.length,
                      itemBuilder: (_, idx) {
                        final m = docs[idx].data();
                        final role = (m['senderRole'] ?? 'user').toString();
                        final senderId = (m['senderId'] ?? '').toString();
                        final senderName = (m['senderName'] ?? '').toString();
                        final text = (m['text'] ?? '').toString();
                        final isSystem = role == 'system';
                        final isMine = senderId == myUid;

                        if (isSystem) {
                          return Center(
                            child: Container(
                              margin: const EdgeInsets.symmetric(vertical: 6),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: t.surfaceElevated,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                text,
                                textAlign: TextAlign.center,
                                style: FolioTypography.mono(
                                  fontSize: 10.5,
                                  color: t.inkMuted,
                                ),
                              ),
                            ),
                          );
                        }

                        return Align(
                          alignment: isMine
                              ? Alignment.centerRight
                              : Alignment.centerLeft,
                          child: Container(
                            constraints: BoxConstraints(
                              maxWidth:
                                  MediaQuery.of(context).size.width * 0.78,
                            ),
                            margin: const EdgeInsets.symmetric(vertical: 4),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: isMine
                                  ? t.signalCoral
                                  : (role == 'admin'
                                      ? t.contrastBlock
                                      : t.surfaceCard),
                              borderRadius: BorderRadius.circular(16),
                              border: isMine
                                  ? null
                                  : Border.all(color: t.borderSubtle),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (!isMine && senderName.isNotEmpty) ...[
                                  Text(
                                    senderName,
                                    style: FolioTypography.mono(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w700,
                                      color: role == 'admin'
                                          ? t.signalCoral
                                          : t.inkMuted,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                ],
                                SelectableText(
                                  text,
                                  style: FolioTypography.body(
                                    fontSize: 13.5,
                                    height: 1.45,
                                    color: isMine
                                        ? Colors.white
                                        : (role == 'admin'
                                            ? t.contrastInk
                                            : t.inkPrimary),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),

              // Rating prompt when closed for user
              if (!isActive && !widget.isStaffMode)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: t.surfaceCard,
                    border: Border(top: BorderSide(color: t.borderSubtle)),
                  ),
                  child: Column(
                    children: [
                      Text(
                        l10n.liveSupportRatePrompt,
                        style: FolioTypography.display(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: t.inkPrimary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(5, (i) {
                          final star = i + 1;
                          final active =
                              (existingRating > 0 ? existingRating : _selectedRating) >=
                                  star;
                          return IconButton(
                            onPressed: existingRating > 0
                                ? null
                                : () => _submitRating(star),
                            icon: Icon(
                              active
                                  ? Icons.star_rounded
                                  : Icons.star_border_rounded,
                              color: Colors.amber,
                              size: 30,
                            ),
                          );
                        }),
                      ),
                    ],
                  ),
                ),

              // Internal Staff Notes box (staff only)
              if (widget.isStaffMode && _internalNotes.isNotEmpty)
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.fromLTRB(12, 0, 12, 6),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.amber.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.amber.withValues(alpha: 0.4)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '🔒 INTERNAL NOTES (${_internalNotes.length})',
                        style: FolioTypography.mono(
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          color: Colors.amber.shade700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      ..._internalNotes.take(5).map(
                        (n) => Text(
                          '${n['senderName'] ?? 'Staff'}: ${n['text'] ?? ''}',
                          style: FolioTypography.body(fontSize: 11.5, color: t.inkPrimary),
                        ),
                      ),
                    ],
                  ),
                ),

              // Composer when active
              if (isActive)
                SafeArea(
                  top: false,
                  child: Container(
                    padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
                    decoration: BoxDecoration(
                      color: t.surfaceCard,
                      border: Border(top: BorderSide(color: t.borderSubtle)),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (widget.isStaffMode) ...[
                          SizedBox(
                            height: 30,
                            child: ListView(
                              scrollDirection: Axis.horizontal,
                              children: [
                                GestureDetector(
                                  onTap: () => setState(() => _internalNoteMode = !_internalNoteMode),
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 6),
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: _internalNoteMode
                                          ? Colors.amber.withValues(alpha: 0.22)
                                          : t.surfaceElevated,
                                      borderRadius: BorderRadius.circular(99),
                                      border: Border.all(
                                        color: _internalNoteMode ? Colors.amber : t.borderSubtle,
                                      ),
                                    ),
                                    child: Text(
                                      _internalNoteMode ? '🔒 Internal Note' : '💬 Reply',
                                      style: FolioTypography.mono(
                                        fontSize: 10,
                                        fontWeight: FontWeight.w700,
                                        color: _internalNoteMode ? Colors.amber.shade700 : t.inkSecondary,
                                      ),
                                    ),
                                  ),
                                ),
                                ...[
                                  'We are reviewing your account now.',
                                  'Could you share a screenshot or exact step?',
                                  'Resolved on our side — please refresh.',
                                ].map((tpl) => GestureDetector(
                                  onTap: () => _msgCtrl.text = tpl,
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 6),
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: t.surfaceElevated,
                                      borderRadius: BorderRadius.circular(99),
                                      border: Border.all(color: t.borderSubtle),
                                    ),
                                    child: Text(
                                      tpl,
                                      style: FolioTypography.body(fontSize: 10.5, color: t.inkSecondary),
                                    ),
                                  ),
                                )),
                              ],
                            ),
                          ),
                          const SizedBox(height: 6),
                        ],
                        Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: _msgCtrl,
                                keyboardType: TextInputType.multiline,
                                maxLines: 6,
                                minLines: 1,
                                maxLength: 15000,
                                buildCounter: (_, {required currentLength, required isFocused, maxLength}) =>
                                    currentLength > 500
                                        ? Text(
                                            '$currentLength / ${maxLength ?? 15000}',
                                            style: FolioTypography.mono(
                                              fontSize: 10,
                                              color: t.inkMuted,
                                            ),
                                          )
                                        : null,
                                style: FolioTypography.body(
                                  fontSize: 14,
                                  color: t.inkPrimary,
                                ),
                                decoration: InputDecoration(
                                  hintText: _internalNoteMode
                                      ? 'Internal note (staff only)...'
                                      : l10n.liveSupportMessageHint,
                                  hintStyle: FolioTypography.body(
                                    fontSize: 13.5,
                                    color: t.inkMuted,
                                  ),
                                  filled: true,
                                  fillColor: _internalNoteMode
                                      ? Colors.amber.withValues(alpha: 0.08)
                                      : t.surfaceElevated,
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 10,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(14),
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            IconButton.filled(
                              onPressed: _sending ? null : _send,
                              style: IconButton.styleFrom(
                                backgroundColor: _internalNoteMode ? Colors.amber.shade700 : t.signalCoral,
                                foregroundColor: Colors.white,
                              ),
                              icon: _sending
                                  ? const SizedBox(
                                      width: 16,
                                      height: 16,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: Colors.white,
                                      ),
                                    )
                                  : const Icon(Icons.send_rounded, size: 19),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
