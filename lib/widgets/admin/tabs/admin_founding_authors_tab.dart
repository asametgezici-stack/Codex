import 'package:cloud_functions/cloud_functions.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../services/founding_author_service.dart';
import '../../../theme/mobile_folio_theme.dart';
import '../../common/codex_cached_image.dart';
import '../../mobile/folio_bento.dart';
import '../../mobile/folio_buttons.dart';
import '../../skeleton/skeleton_loaders.dart';

class AdminFoundingAuthorsTab extends StatefulWidget {
  final void Function(String uid, String name)? onShowNotification;

  const AdminFoundingAuthorsTab({
    super.key,
    this.onShowNotification,
  });

  @override
  State<AdminFoundingAuthorsTab> createState() =>
      _AdminFoundingAuthorsTabState();
}

class _AdminFoundingAuthorsTabState extends State<AdminFoundingAuthorsTab> {
  static const Color _midnightCharcoal = Color(0xFF0E1017);
  static const Color _codexOrange = Color(0xFFF97316);
  static const Color _goldAccent = Color(0xFFF59E0B);
  static const Color _warmIvory = Color(0xFFFAF7F2);

  String _statusFilter = 'pending'; // pending | approved | rejected
  FoundingAuthorQuota _quota = const FoundingAuthorQuota();
  List<FoundingAuthorApplication> _items = const [];
  bool _loading = true;
  String? _busyUid;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    if (mounted) {
      setState(() {
        _loading = true;
        _error = null;
      });
    }
    try {
      final res = await FoundingAuthorService.instance.adminListApplications(
        status: _statusFilter,
        limit: 60,
      );
      if (!mounted) return;
      setState(() {
        _quota = res.quota;
        _items = res.items;
        _loading = false;
      });
    } on FirebaseFunctionsException catch (e) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = e.message ?? e.code;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = e.toString();
      });
    }
  }

  Future<void> _openLinkOrCopy(String raw) async {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) return;
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    Uri? uri;
    if (trimmed.startsWith('http://') || trimmed.startsWith('https://')) {
      uri = Uri.tryParse(trimmed);
    } else if (trimmed.contains('.') && !trimmed.contains(' ')) {
      uri = Uri.tryParse('https://$trimmed');
    }

    if (uri != null && uri.host.isNotEmpty) {
      try {
        final launched = await launchUrl(
          uri,
          mode: LaunchMode.externalApplication,
        );
        if (launched) return;
      } catch (_) {}
    }

    await Clipboard.setData(ClipboardData(text: trimmed));
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${l10n.copied}: $trimmed'),
          backgroundColor: t.contrastBlock,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  Future<void> _confirmAndApprove(FoundingAuthorApplication item) async {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: t.surfaceCard,
        title: Text(
          l10n.foundingAuthorAdminApprove,
          style: FolioTypography.display(color: t.inkPrimary, fontSize: 18),
        ),
        content: Text(
          l10n.foundingAuthorAdminConfirmApprove,
          style: FolioTypography.body(color: t.inkSecondary, fontSize: 13.5),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          FolioTactileButton(
            label: l10n.foundingAuthorAdminApprove,
            height: 40,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            onPressed: () => Navigator.pop(ctx, true),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    await _runReviewAction(item.uid, 'approve');
  }

  Future<void> _confirmAndReject(FoundingAuthorApplication item) async {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final reasonCtrl = TextEditingController();
    final reason = await showDialog<String?>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: t.surfaceCard,
        title: Text(
          l10n.foundingAuthorAdminReject,
          style: FolioTypography.display(color: t.inkPrimary, fontSize: 18),
        ),
        content: TextField(
          controller: reasonCtrl,
          minLines: 2,
          maxLines: 4,
          maxLength: 500,
          style: FolioTypography.body(color: t.inkPrimary, fontSize: 13.5),
          decoration: InputDecoration(
            hintText: l10n.foundingAuthorAdminRejectHint,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, null),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: t.statusDanger,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.pop(ctx, reasonCtrl.text.trim()),
            child: Text(l10n.foundingAuthorAdminReject),
          ),
        ],
      ),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) => reasonCtrl.dispose());
    if (reason == null || !mounted) return;
    await _runReviewAction(item.uid, 'reject', rejectionReason: reason);
  }

  Future<void> _confirmAndRevoke(FoundingAuthorApplication item) async {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: t.surfaceCard,
        title: Text(
          l10n.foundingAuthorAdminRevoke,
          style: FolioTypography.display(color: t.inkPrimary, fontSize: 18),
        ),
        content: Text(
          l10n.foundingAuthorAdminConfirmRevoke,
          style: FolioTypography.body(color: t.inkSecondary, fontSize: 13.5),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: t.statusDanger,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.foundingAuthorAdminRevoke),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    await _runReviewAction(item.uid, 'revoke');
  }

  Future<void> _runReviewAction(
    String targetUid,
    String action, {
    String? rejectionReason,
  }) async {
    if (_busyUid != null) return;
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final t = context.folio;
    setState(() => _busyUid = targetUid);
    try {
      final res = await FoundingAuthorService.instance.adminReviewApplication(
        targetUid: targetUid,
        action: action,
        rejectionReason: rejectionReason,
      );
      if (!mounted) return;
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            action == 'approve' && res.foundingNumber != null
                ? '${l10n.success} (${l10n.foundingAuthorBadgeNum('${res.foundingNumber}')})'
                : l10n.success,
          ),
          backgroundColor:
              action == 'approve' ? t.statusSuccess : _codexOrange,
        ),
      );
      await _load();
    } on FirebaseFunctionsException catch (e) {
      if (mounted) {
        messenger.showSnackBar(
          SnackBar(
            content: Text(
              e.message?.trim().isNotEmpty == true
                  ? e.message!
                  : l10n.error(e.code),
            ),
            backgroundColor: t.statusDanger,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        messenger.showSnackBar(
          SnackBar(
            content: Text(l10n.error(e.toString())),
            backgroundColor: t.statusDanger,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _busyUid = null);
    }
  }

  String _formatDate(int? ms) {
    if (ms == null || ms <= 0) return '';
    final dt = DateTime.fromMillisecondsSinceEpoch(ms);
    return DateFormat('dd.MM.yyyy HH:mm').format(dt);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final int maxSlots = _quota.maxSlots > 0 ? _quota.maxSlots : 100;
    final int approved = _quota.approvedCount.clamp(0, maxSlots);
    final int remaining = _quota.remainingSlots.clamp(0, maxSlots);
    final double ratio = (approved / maxSlots).clamp(0.0, 1.0);

    final filters = [
      ('pending', l10n.webStatusPending),
      ('approved', l10n.webStatusApproved),
      ('rejected', l10n.webStatusRejected),
    ];

    return Column(
      children: [
        // 1. Live Quota Bar Card
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 8, 14, 8),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: _midnightCharcoal,
              borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
              border: Border.all(
                color: _goldAccent.withValues(alpha: 0.45),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.workspace_premium_rounded,
                      color: _goldAccent,
                      size: 18,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        l10n.foundingAuthorSlotsFilled(
                          '$approved',
                          '$maxSlots',
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: FolioTypography.mono(
                          color: _warmIvory,
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      l10n.foundingAuthorSlotsLeft('$remaining', '$maxSlots'),
                      style: FolioTypography.mono(
                        color: const Color(0xFFFDE68A),
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(99),
                  child: LinearProgressIndicator(
                    value: ratio,
                    minHeight: 7,
                    backgroundColor: Colors.white.withValues(alpha: 0.14),
                    valueColor:
                        const AlwaysStoppedAnimation<Color>(_codexOrange),
                  ),
                ),
              ],
            ),
          ),
        ),

        // 2. Filter Chips Row
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 0, 14, 8),
          child: Row(
            children: filters.map((f) {
              final selected = _statusFilter == f.$1;
              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    right: f == filters.last ? 0 : 6,
                  ),
                  child: GestureDetector(
                    onTap: () {
                      if (_statusFilter == f.$1) return;
                      setState(() => _statusFilter = f.$1);
                      _load();
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 9),
                      decoration: BoxDecoration(
                        color: selected ? _codexOrange : t.surfaceCard,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: selected ? _codexOrange : t.borderSubtle,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        f.$2,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: FolioTypography.mono(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: selected ? Colors.white : t.inkSecondary,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),

        // 3. Applications List
        Expanded(
          child: _loading
              ? const NotificationListSkeleton()
              : _error != null
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              l10n.error(_error!),
                              textAlign: TextAlign.center,
                              style: FolioTypography.body(
                                color: t.statusDanger,
                              ),
                            ),
                            const SizedBox(height: 12),
                            FolioTactileButton(
                              label: l10n.retry,
                              height: 42,
                              onPressed: _load,
                            ),
                          ],
                        ),
                      ),
                    )
                  : RefreshIndicator(
                      color: _codexOrange,
                      onRefresh: _load,
                      child: _items.isEmpty
                          ? ListView(
                              physics: const AlwaysScrollableScrollPhysics(),
                              children: [
                                const SizedBox(height: 64),
                                Center(
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 24),
                                    child: Text(
                                      l10n.foundingAuthorAdminEmpty,
                                      textAlign: TextAlign.center,
                                      style: FolioTypography.body(
                                        color: t.inkMuted,
                                        fontSize: 13.5,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            )
                          : ListView.builder(
                              physics: const AlwaysScrollableScrollPhysics(
                                parent: BouncingScrollPhysics(),
                              ),
                              padding: const EdgeInsets.fromLTRB(14, 4, 14, 28),
                              itemCount: _items.length,
                              itemBuilder: (context, idx) =>
                                  _buildApplicationCard(_items[idx], l10n, t),
                            ),
                    ),
        ),
      ],
    );
  }

  Widget _buildApplicationCard(
    FoundingAuthorApplication item,
    AppLocalizations l10n,
    FolioTokens t,
  ) {
    final bool busy = _busyUid == item.uid;
    final String displayName =
        item.userName.isNotEmpty ? item.userName : l10n.adminUnnamedUpper;
    final String createdStr = _formatDate(item.createdAtMs);

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: FolioBentoCard(
        padding: const EdgeInsets.all(14),
        borderRadius: FolioMetrics.midRadius,
        borderColor: item.status == 'approved'
            ? _goldAccent.withValues(alpha: 0.45)
            : t.borderSubtle,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header row: avatar + identity + #N seal / message action
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CodexAvatar(
                  imageUrl: item.userPic,
                  name: displayName,
                  radius: 22,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 6,
                        runSpacing: 4,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(
                            displayName,
                            style: FolioTypography.display(
                              color: t.inkPrimary,
                              fontSize: 15.5,
                            ),
                          ),
                          if (item.foundingNumber != null &&
                              item.foundingNumber! > 0)
                            FolioMonoBadge(
                              label: l10n.foundingAuthorBadgeNum(
                                '${item.foundingNumber}',
                              ),
                              backgroundColor: _midnightCharcoal,
                              textColor: const Color(0xFFFDE68A),
                              borderColor: _goldAccent.withValues(alpha: 0.6),
                              fontSize: 9.5,
                            ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        [
                          if (item.userUsername.isNotEmpty)
                            item.userUsername.startsWith('@')
                                ? item.userUsername
                                : '@${item.userUsername}',
                          if (item.userEmail.isNotEmpty) item.userEmail,
                        ].join(' · '),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: FolioTypography.mono(
                          color: t.inkMuted,
                          fontSize: 10.5,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        children: [
                          FolioMonoBadge(
                            label: l10n.foundingAuthorAdminAppliedFrom(
                              item.appliedFrom,
                            ),
                            fontSize: 9.5,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                          ),
                          if (createdStr.isNotEmpty)
                            Text(
                              createdStr,
                              style: FolioTypography.mono(
                                color: t.inkMuted,
                                fontSize: 10,
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
                if (widget.onShowNotification != null)
                  IconButton(
                    icon: Icon(
                      Icons.message_outlined,
                      size: 19,
                      color: t.petrolTeal,
                    ),
                    onPressed: () =>
                        widget.onShowNotification!(item.uid, displayName),
                    visualDensity: VisualDensity.compact,
                  ),
              ],
            ),

            const SizedBox(height: 12),
            Divider(color: t.borderSubtle, height: 1),
            const SizedBox(height: 10),

            // Books
            Text(
              l10n.foundingAuthorFieldBooksLabel,
              style: FolioTypography.mono(
                color: t.inkMuted,
                fontSize: 10,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              item.previousBooks,
              style: FolioTypography.body(
                color: t.inkPrimary,
                fontSize: 13,
                height: 1.4,
              ),
            ),

            // Platforms
            if (item.publishedPlatforms.isNotEmpty) ...[
              const SizedBox(height: 10),
              Text(
                l10n.foundingAuthorFieldPlatformsLabel,
                style: FolioTypography.mono(
                  color: t.inkMuted,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 5),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: item.publishedPlatforms
                    .map((p) => FolioMonoBadge(
                          label: p,
                          backgroundColor: _codexOrange.withValues(alpha: 0.12),
                          textColor: _codexOrange,
                          borderColor: _codexOrange.withValues(alpha: 0.35),
                        ))
                    .toList(),
              ),
            ],

            // Clickable Social Links
            if (item.socialLinks.isNotEmpty) ...[
              const SizedBox(height: 10),
              Text(
                l10n.foundingAuthorFieldSocialsLabel,
                style: FolioTypography.mono(
                  color: t.inkMuted,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 5),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: item.socialLinks.map((link) {
                  return InkWell(
                    onTap: () => _openLinkOrCopy(link),
                    borderRadius: BorderRadius.circular(8),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: t.petrolTeal.withValues(alpha: 0.10),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: t.petrolTeal.withValues(alpha: 0.35),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.open_in_new_rounded,
                            size: 12.5,
                            color: t.petrolTeal,
                          ),
                          const SizedBox(width: 4),
                          Flexible(
                            child: Text(
                              link,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: FolioTypography.mono(
                                color: t.petrolTeal,
                                fontSize: 10.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],

            // Print Book Sales URL
            if (item.printBookSalesUrl.isNotEmpty) ...[
              const SizedBox(height: 10),
              Text(
                l10n.foundingAuthorFieldPrintUrlLabel,
                style: FolioTypography.mono(
                  color: t.inkMuted,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 5),
              InkWell(
                onTap: () => _openLinkOrCopy(item.printBookSalesUrl),
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: _goldAccent.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: _goldAccent.withValues(alpha: 0.4),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.shopping_bag_outlined,
                        size: 14,
                        color: _goldAccent,
                      ),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          item.printBookSalesUrl,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: FolioTypography.mono(
                            color: _goldAccent,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],

            // Optional Author Note
            if (item.authorNote.isNotEmpty) ...[
              const SizedBox(height: 10),
              Text(
                l10n.foundingAuthorFieldNoteLabel,
                style: FolioTypography.mono(
                  color: t.inkMuted,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                item.authorNote,
                style: FolioTypography.body(
                  color: t.inkSecondary,
                  fontSize: 12.5,
                  height: 1.4,
                ),
              ),
            ],

            // Rejection reason (if rejected)
            if (item.rejectionReason.isNotEmpty) ...[
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: t.statusDanger.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(9),
                  border: Border.all(
                    color: t.statusDanger.withValues(alpha: 0.35),
                  ),
                ),
                child: Text(
                  item.rejectionReason,
                  style: FolioTypography.body(
                    color: t.statusDanger,
                    fontSize: 12,
                  ),
                ),
              ),
            ],

            // Action Buttons
            const SizedBox(height: 14),
            if (item.status == 'approved')
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: busy ? null : () => _confirmAndRevoke(item),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: t.statusDanger,
                    side: BorderSide(color: t.statusDanger.withValues(alpha: 0.5)),
                    padding: const EdgeInsets.symmetric(vertical: 11),
                  ),
                  icon: busy
                      ? SizedBox(
                          width: 14,
                          height: 14,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: t.statusDanger,
                          ),
                        )
                      : const Icon(Icons.remove_circle_outline_rounded, size: 17),
                  label: Text(l10n.foundingAuthorAdminRevoke),
                ),
              )
            else
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: busy ? null : () => _confirmAndReject(item),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: t.statusDanger,
                        side: BorderSide(
                          color: t.statusDanger.withValues(alpha: 0.5),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 11),
                      ),
                      icon: const Icon(Icons.close_rounded, size: 16),
                      label: Text(
                        l10n.foundingAuthorAdminReject,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    flex: 2,
                    child: FolioTactileButton(
                      label: l10n.foundingAuthorAdminApprove,
                      leadingIcon: Icons.verified_rounded,
                      height: 44,
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      phase: busy
                          ? FolioButtonPhase.loading
                          : FolioButtonPhase.idle,
                      onPressed: busy ? null : () => _confirmAndApprove(item),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
