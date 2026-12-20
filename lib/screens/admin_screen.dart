import 'dart:io';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:image_picker/image_picker.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/skeleton/skeleton_loaders.dart';

import '../providers/admin_auth_provider.dart';
import '../services/admin_service.dart';
import '../widgets/admin/tabs/admin_live_support_tab.dart';
import '../widgets/admin/tabs/admin_rbac_roles_tab.dart';
import '../widgets/admin/tabs/admin_sales_tab.dart';
import '../widgets/admin/tabs/admin_withdrawals_tab.dart';
import '../widgets/admin/tabs/admin_verification_tab.dart';
import '../widgets/admin/tabs/admin_founding_authors_tab.dart';
import '../widgets/admin/tabs/admin_subscription_tab.dart';
import '../widgets/admin/tabs/admin_store_tab.dart';
import '../widgets/admin/tabs/admin_featured_tab.dart';
import '../widgets/admin/tabs/admin_editor_picks_tab.dart';
import '../widgets/admin/tabs/admin_config_tab.dart';
import '../widgets/admin/tabs/admin_feedback_tab.dart';
import '../widgets/admin/tabs/admin_stats_tab.dart';
import '../widgets/admin/tabs/admin_announcements_tab.dart';
import '../widgets/admin/tabs/admin_users_tab.dart';
import '../widgets/admin/tabs/admin_daily_quote_tab.dart';
import '../widgets/admin/tabs/admin_reports_tab.dart';
import '../widgets/admin/tabs/admin_command_center_tab.dart';
import '../widgets/admin/dialogs/multi_language_notification_dialog.dart';

class AdminScreen extends StatefulWidget {
  final String initialModule;
  const AdminScreen({super.key, this.initialModule = 'overview'});

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  AppLocalizations get l10n => AppLocalizations.of(context)!;

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final AdminService _adminService = AdminService();
  bool _isUploadingLogo = false;
  bool _isFixingData = false;
  String _activeModule = 'overview';
  int _subIndex = 0;
  Map<String, dynamic> _claims = const {};

  Future<void> _pickAndUploadLogo() async {
    final l10n = this.l10n;
    final messenger = ScaffoldMessenger.of(context);
    try {
      final picked = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        imageQuality: 90,
        maxWidth: 1024,
      );
      if (picked == null) return;
      if (mounted) setState(() => _isUploadingLogo = true);
      await _adminService.uploadLogo(kIsWeb ? picked : File(picked.path));
      messenger.showSnackBar(
        SnackBar(
          content: Text(l10n.adminLogoUpdatedSuccess),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      messenger.showSnackBar(
        SnackBar(
            content: Text(l10n.adminLogoUploadError(e.toString())),
            backgroundColor: Colors.red),
      );
    } finally {
      if (mounted) setState(() => _isUploadingLogo = false);
    }
  }

  Future<void> _rebuildLeaderboards() async {
    final l10n = this.l10n;
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _isFixingData = true);
    try {
      await FirebaseFunctions.instanceFor(region: 'us-central1')
          .httpsCallable('rebuildLeaderboardsNow')
          .call();
      messenger.showSnackBar(
        SnackBar(
          content: Text(l10n.adminLeaderboardRebuilt),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(l10n.error(e.toString())),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) setState(() => _isFixingData = false);
    }
  }

  Future<void> _rebuildDiscoveryFeeds() async {
    final l10n = this.l10n;
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _isFixingData = true);
    try {
      final result = await FirebaseFunctions.instanceFor(region: 'us-central1')
          .httpsCallable('rebuildDiscoveryFeedsNow')
          .call();
      final data = result.data as Map?;
      final disc = (data?['discovery'] as Map?) ?? data;
      final stories = (disc?['totalPublished'] as num?)?.toInt() ?? 0;
      final langs = (disc?['languagesBuilt'] as num?)?.toInt() ?? 0;
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            l10n.adminDiscoveryRefreshed('$stories', '$langs'),
          ),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(l10n.adminDiscoveryRefreshFailed(e.toString())),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) setState(() => _isFixingData = false);
    }
  }

  bool get isLocalUser => Localizations.localeOf(context).languageCode == 'tr';
  String get currencySym => isLocalUser ? "₺" : "\$";

  @override
  void initState() {
    super.initState();
    _activeModule = widget.initialModule;
    FirebaseAuth.instance.currentUser?.getIdTokenResult().then((res) {
      if (mounted && res.claims != null) {
        setState(() => _claims = Map<String, dynamic>.from(res.claims!));
      }
    }).catchError((_) {});
  }

  Future<void> _reviewCreatorApp(
    String targetUid,
    String kind,
    bool approve,
  ) async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      await FirebaseFunctions.instanceFor(region: 'us-central1')
          .httpsCallable('adminReviewCreatorApplication')
          .call({'targetUid': targetUid, 'kind': kind, 'approve': approve});
      messenger.showSnackBar(
        SnackBar(
          content: Text(l10n.success),
          backgroundColor: approve ? Colors.green : Colors.orange,
        ),
      );
    } catch (e) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(l10n.error(e.toString())),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _showNotificationDialog({String? specificUserId, String? userName}) {
    final titleController = TextEditingController(text: l10n.sistemMesaji);
    final messageController = TextEditingController();
    final t = context.folio;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: t.surfaceCard,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
          side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
        ),
        title: Text(
          specificUserId == null
              ? l10n.topluSistemMesaji1
              : l10n.adminPrivateMessageForUser('$userName'),
          style: FolioTypography.display(color: t.inkPrimary, fontSize: 17),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              style: FolioTypography.body(color: t.inkPrimary, fontSize: 14),
              decoration: InputDecoration(
                labelText: l10n.editorPicksTitleLabel,
                labelStyle: FolioTypography.body(color: t.inkSecondary, fontSize: 13),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                ),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: messageController,
              maxLines: 4,
              style: FolioTypography.body(color: t.inkPrimary, fontSize: 14),
              decoration: InputDecoration(
                labelText: l10n.mesajiniz,
                labelStyle: FolioTypography.body(color: t.inkSecondary, fontSize: 13),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(
              l10n.editorPicksCancel,
              style: FolioTypography.body(color: t.inkSecondary),
            ),
          ),
          FolioTactileButton(
            label: l10n.sendAction,
            leadingIcon: Icons.send_rounded,
            height: 40,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            onPressed: () async {
              final title = titleController.text.trim();
              final message = messageController.text.trim();
              if (message.isEmpty) return;
              final messenger = ScaffoldMessenger.of(context);
              Navigator.pop(ctx);
              if (mounted) setState(() => _isFixingData = true);
              try {
                final sentCount = await _adminService.sendSystemNotification(
                  targetUserIds: specificUserId != null ? [specificUserId] : null,
                  title: title.isNotEmpty ? title : l10n.sistemMesaji,
                  message: message,
                );
                messenger.showSnackBar(
                  SnackBar(
                    content: Text(
                      l10n.adminNotifSentToUsersCount('$sentCount'),
                    ),
                    backgroundColor: Colors.green,
                  ),
                );
              } catch (e) {
                messenger.showSnackBar(
                  SnackBar(
                    content: Text(l10n.adminNotifError(e.toString())),
                    backgroundColor: Colors.red,
                  ),
                );
              } finally {
                if (mounted) setState(() => _isFixingData = false);
              }
            },
          ),
        ],
      ),
    ).whenComplete(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        titleController.dispose();
        messageController.dispose();
      });
    });
  }

  void _showLanguageNotificationDialog() {
    MultiLanguageNotificationDialog.show(
      context,
      adminService: _adminService,
      onLoadingStateChanged: (isFixing) {
        if (mounted) setState(() => _isFixingData = isFixing);
      },
    );
  }

  Future<void> _showPackageDialog({DocumentSnapshot? doc}) async {
    final coinController = TextEditingController(
        text: doc != null ? doc['amount'].toString() : '');
    final priceController =
        TextEditingController(text: doc != null ? doc['price'].toString() : '');
    final priceUsdController = TextEditingController(
        text: doc != null
            ? (doc.data() as Map)['priceUSD']?.toString() ?? ''
            : '');
    final productIdController = TextEditingController(
        text: doc != null
            ? (doc.data() as Map)['productId']?.toString() ?? ''
            : '');

    await showDialog(
      context: context,
      builder: (ctx) {
        final t = ctx.folio;
        return AlertDialog(
          backgroundColor: t.surfaceCard,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
            side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
          ),
          title: Text(
            doc == null ? l10n.addNewPackage : l10n.editPackage,
            style: FolioTypography.display(color: t.inkPrimary, fontSize: 18),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: coinController,
                  keyboardType: TextInputType.number,
                  style: FolioTypography.body(color: t.inkPrimary, fontSize: 14),
                  decoration: InputDecoration(
                    labelText: l10n.coinMiktari,
                    labelStyle: FolioTypography.body(color: t.inkSecondary, fontSize: 13),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: priceController,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  style: FolioTypography.body(color: t.inkPrimary, fontSize: 14),
                  decoration: InputDecoration(
                    labelText: "${l10n.fiyat} (₺ / TRY)",
                    labelStyle: FolioTypography.body(color: t.inkSecondary, fontSize: 13),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: priceUsdController,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  style: FolioTypography.body(color: t.inkPrimary, fontSize: 14),
                  decoration: InputDecoration(
                    labelText: "${l10n.fiyat} (\$ / USD)",
                    labelStyle: FolioTypography.body(color: t.inkSecondary, fontSize: 13),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: productIdController,
                  style: FolioTypography.body(color: t.inkPrimary, fontSize: 14),
                  decoration: InputDecoration(
                    labelText: l10n.magazaUrunId,
                    labelStyle: FolioTypography.body(color: t.inkSecondary, fontSize: 13),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                    ),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(
                l10n.editorPicksCancel,
                style: FolioTypography.body(color: t.inkSecondary, fontWeight: FontWeight.w600),
              ),
            ),
            FolioTactileButton(
              label: doc == null
                  ? folioUpper(context, l10n.add)
                  : folioUpper(context, l10n.update),
              height: 40,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              onPressed: () async {
                final int? coins = int.tryParse(coinController.text);
                final double? price = double.tryParse(priceController.text);
                if (coins == null || price == null) return;
                await _adminService.addOrUpdateCoinPackage(
                    docId: doc?.id,
                    coins: coins,
                    price: price,
                    priceUSD: double.tryParse(priceUsdController.text),
                    productId: productIdController.text.trim());
                if (ctx.mounted) Navigator.pop(ctx);
              },
            ),
          ],
        );
      },
    ).whenComplete(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        coinController.dispose();
        priceController.dispose();
        priceUsdController.dispose();
        productIdController.dispose();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = context.folio;
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser == null) {
      return Scaffold(
        backgroundColor: t.bgCanvas,
        body: Center(
          child: Text(
            l10n.girisYapmalisiniz,
            style: FolioTypography.body(color: t.inkSecondary),
          ),
        ),
      );
    }

    return StreamBuilder<DocumentSnapshot>(
      stream: FirebaseFirestore.instance
          .collection('users')
          .doc(currentUser.uid)
          .snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return Scaffold(
            backgroundColor: t.bgCanvas,
            body: const SingleChildScrollView(child: SearchResultSkeleton(count: 6)),
          );
        }
        final userData = snapshot.data!.data() as Map<String, dynamic>? ?? {};
        final staff = StaffAccess.fromUserData(userData, claims: _claims);
        if (!staff.isStaff) {
          return Scaffold(
            backgroundColor: t.bgCanvas,
            appBar: AppBar(backgroundColor: t.bgCanvas),
            body: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  l10n.adminV2NoRoleAccess,
                  textAlign: TextAlign.center,
                  style: FolioTypography.body(color: t.statusDanger),
                ),
              ),
            ),
          );
        }

        // Dynamic Role-Scoped Command Modules
        final modules = <(String, String, IconData)>[
          ('overview', l10n.adminV2ModOverview, Icons.dashboard_rounded),
          if (staff.canAccessLiveSupport)
            ('support', l10n.adminV2ModLiveSupport, Icons.headset_mic_rounded),
          if (staff.hasRole('moderation_admin'))
            ('moderation', l10n.adminV2ModModeration, Icons.gavel_rounded),
          if (staff.hasRole('finance_admin'))
            ('finance', l10n.adminV2ModFinance, Icons.account_balance_wallet_rounded),
          if (staff.hasRole('editorial_admin'))
            ('editorial', l10n.adminV2ModEditorial, Icons.auto_awesome_rounded),
          if (staff.hasRole('community_admin'))
            ('community', l10n.adminV2ModCommunity, Icons.groups_rounded),
          if (staff.hasAnyRole(['super_admin', 'moderation_admin', 'finance_admin']))
            ('users', l10n.adminV2ModUsers, Icons.people_alt_rounded),
          if (staff.isSuperAdmin)
            ('system', l10n.adminV2ModSystemRbac, Icons.admin_panel_settings_rounded),
        ];

        final validModuleIds = modules.map((m) => m.$1).toSet();
        final currentModule = validModuleIds.contains(_activeModule)
            ? _activeModule
            : modules.first.$1;

        Widget buildModuleBody() {
          switch (currentModule) {
            case 'overview':
              return Column(
                children: [
                  if (staff.isSuperAdmin)
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.fromLTRB(16, 10, 16, 4),
                      child: Row(
                        children: [
                          _quickActionChip(
                            icon: Icons.campaign_rounded,
                            label: l10n.duyurular,
                            onTap: _showLanguageNotificationDialog,
                          ),
                          const SizedBox(width: 8),
                          _quickActionChip(
                            icon: Icons.explore_rounded,
                            label: l10n.webAdminRefreshDiscoveryBtn,
                            onTap: _isFixingData ? null : _rebuildDiscoveryFeeds,
                          ),
                          const SizedBox(width: 8),
                          _quickActionChip(
                            icon: Icons.leaderboard_rounded,
                            label: l10n.adminRebuildLeaderboardsBtn,
                            onTap: _isFixingData ? null : _rebuildLeaderboards,
                          ),
                        ],
                      ),
                    ),
                  Expanded(child: AdminStatsTab(staffAccess: staff)),
                ],
              );

            case 'support':
              final showLegacyFeedback =
                  staff.hasAnyRole(['support_agent', 'super_admin']);
              return Column(
                children: [
                  if (showLegacyFeedback)
                    _buildSubPills([
                      l10n.liveSupportTitle,
                      l10n.mesajlar,
                    ]),
                  Expanded(
                    child: (_subIndex == 1 && showLegacyFeedback)
                        ? AdminFeedbackTab(canSendBulkPush: staff.isSuperAdmin)
                        : AdminLiveSupportTab(staffAccess: staff),
                  ),
                ],
              );

            case 'moderation':
              return const AdminReportsTab();

            case 'finance':
              return Column(
                children: [
                  _buildSubPills([
                    l10n.odemeler,
                    l10n.satislar,
                    l10n.magaza,
                    l10n.adminEconomySettingsTitle,
                  ]),
                  Expanded(
                    child: _subIndex == 0
                        ? AdminWithdrawalsTab(
                            currencySym: currencySym,
                            onApprove: _adminService.approveWithdrawal,
                            onReject: _adminService.rejectWithdrawal,
                          )
                        : _subIndex == 1
                            ? AdminSalesTab(currencySym: currencySym)
                            : AdminStoreTab(
                                initialSubTab: _subIndex == 3 ? 1 : 0,
                                onShowDialog: (doc) =>
                                    _showPackageDialog(doc: doc),
                                onDelete: _adminService.deleteCoinPackage,
                              ),
                  ),
                ],
              );

            case 'editorial':
              return Column(
                children: [
                  _buildSubPills([
                    l10n.foundingAuthorAdminTabTitle,
                    l10n.approvals,
                    l10n.abonelik,
                    l10n.showcase,
                    l10n.secki,
                    l10n.webAdminHomeSectionsTitle,
                    l10n.dailyQuoteTitle,
                    l10n.duyurular,
                  ]),
                  Expanded(
                    child: _subIndex == 0
                        ? AdminFoundingAuthorsTab(
                            onShowNotification: (id, name) =>
                                _showNotificationDialog(
                                  specificUserId: id,
                                  userName: name,
                                ),
                          )
                        : _subIndex == 1
                            ? AdminVerificationTab(
                                onApprove: (uid) =>
                                    _reviewCreatorApp(uid, 'verification', true),
                                onReject: (uid) =>
                                    _reviewCreatorApp(uid, 'verification', false),
                                onShowNotification: (id, name) =>
                                    _showNotificationDialog(
                                      specificUserId: id,
                                      userName: name,
                                    ),
                              )
                            : _subIndex == 2
                                ? AdminSubscriptionTab(
                                    onApprove: (uid) => _reviewCreatorApp(
                                        uid, 'subscription', true),
                                    onReject: (uid) => _reviewCreatorApp(
                                        uid, 'subscription', false),
                                    onShowNotification: (id, name) =>
                                        _showNotificationDialog(
                                          specificUserId: id,
                                          userName: name,
                                        ),
                                  )
                                : _subIndex == 3
                                    ? AdminFeaturedTab(
                                        isFixingData: _isFixingData,
                                        onCleanup: _adminService
                                            .cleanupInvalidFeaturedStories,
                                        onToggle:
                                            _adminService.toggleFeaturedStory,
                                      )
                                    : _subIndex == 4
                                        ? const AdminEditorPicksTab()
                                        : _subIndex == 5
                                            ? AdminConfigTab(
                                                homeSectionsOnly: true,
                                                isUploadingLogo:
                                                    _isUploadingLogo,
                                                onPickLogo: _pickAndUploadLogo,
                                                onResetLogo:
                                                    _adminService.resetLogo,
                                                onUpdateGeneral: _adminService
                                                    .updateGeneralConfig,
                                              )
                                            : _subIndex == 6
                                                ? const AdminDailyQuoteTab()
                                                : const AdminAnnouncementsTab(),
                  ),
                ],
              );

            case 'community':
              return AdminCommandCenterTab(staffAccess: staff);

            case 'users':
              return AdminUsersTab(
                staffAccess: staff,
                onShowNotification: (id, name) => _showNotificationDialog(
                  specificUserId: id,
                  userName: name,
                ),
              );

            case 'system':
              return Column(
                children: [
                  _buildSubPills([
                    l10n.adminV2AssignRolesTitle,
                    l10n.ayarlar,
                    l10n.adminCmdCenterTitle,
                  ]),
                  Expanded(
                    child: _subIndex == 0
                        ? const AdminRbacRolesTab()
                        : _subIndex == 1
                            ? AdminConfigTab(
                                isUploadingLogo: _isUploadingLogo,
                                onPickLogo: _pickAndUploadLogo,
                                onResetLogo: _adminService.resetLogo,
                                onUpdateGeneral:
                                    _adminService.updateGeneralConfig,
                              )
                            : AdminCommandCenterTab(staffAccess: staff),
                  ),
                ],
              );

            default:
              return AdminStatsTab(staffAccess: staff);
          }
        }

        final showStoreFab = currentModule == 'finance' && _subIndex == 2;
        final activeMod = modules.firstWhere(
          (m) => m.$1 == currentModule,
          orElse: () => modules.first,
        );

        return Scaffold(
          key: _scaffoldKey,
          backgroundColor: t.bgCanvas,
          drawer: Drawer(
            width: 288,
            backgroundColor: t.contrastBlock,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.horizontal(right: Radius.circular(24)),
            ),
            child: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    padding: const EdgeInsets.fromLTRB(18, 18, 16, 16),
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: Colors.white.withValues(alpha: 0.09),
                        ),
                      ),
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          t.contrastBlock,
                          Color.lerp(t.contrastBlock, t.signalCoral, 0.14) ??
                              t.contrastBlock,
                        ],
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 38,
                              height: 38,
                              decoration: BoxDecoration(
                                color: t.signalCoral.withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: t.signalCoral.withValues(alpha: 0.5),
                                ),
                              ),
                              child: Icon(
                                Icons.admin_panel_settings_rounded,
                                color: t.signalCoral,
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                l10n.adminV2ConsoleTitle,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: FolioTypography.display(
                                  fontSize: 16.5,
                                  fontWeight: FontWeight.w800,
                                  color: t.contrastInk,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: staff.adminRoles.map((r) {
                            return Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: t.signalCoral.withValues(alpha: 0.16),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: t.signalCoral.withValues(alpha: 0.4),
                                ),
                              ),
                              child: Text(
                                adminRoleDisplayLabel(r, l10n),
                                style: FolioTypography.mono(
                                  fontSize: 9.5,
                                  fontWeight: FontWeight.w700,
                                  color: t.signalCoral,
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 12,
                      ),
                      children: modules.map((m) {
                        final (id, label, icon) = m;
                        final active = currentModule == id;
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: Material(
                            color: active
                                ? t.signalCoral
                                : Colors.white.withValues(alpha: 0.05),
                            borderRadius: BorderRadius.circular(14),
                            child: InkWell(
                              borderRadius: BorderRadius.circular(14),
                              onTap: () {
                                setState(() {
                                  _activeModule = id;
                                  _subIndex = 0;
                                });
                                Navigator.pop(context);
                              },
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 12,
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      icon,
                                      size: 19,
                                      color: active
                                          ? Colors.white
                                          : t.signalCoral,
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Text(
                                        label,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: FolioTypography.body(
                                          fontSize: 13.5,
                                          fontWeight: FontWeight.w700,
                                          color: active
                                              ? Colors.white
                                              : t.contrastInk
                                                  .withValues(alpha: 0.9),
                                        ),
                                      ),
                                    ),
                                    if (active)
                                      const Icon(
                                        Icons.chevron_right_rounded,
                                        size: 18,
                                        color: Colors.white,
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(12, 8, 12, 14),
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Navigator.pop(context);
                        Navigator.pop(context);
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: t.contrastInk.withValues(alpha: 0.8),
                        side: BorderSide(
                          color: Colors.white.withValues(alpha: 0.16),
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 11),
                      ),
                      icon: const Icon(Icons.arrow_back_rounded, size: 17),
                      label: Text(l10n.cancel),
                    ),
                  ),
                ],
              ),
            ),
          ),
          body: SafeArea(
            child: Column(
              children: [
                // Compact Nocturnal Command Studio Header with Slide-Out Drawer Trigger
                Container(
                  margin: const EdgeInsets.fromLTRB(12, 8, 12, 6),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: t.contrastBlock,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: t.signalCoral.withValues(alpha: 0.35),
                    ),
                  ),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () => _scaffoldKey.currentState?.openDrawer(),
                        child: Container(
                          width: 38,
                          height: 38,
                          decoration: BoxDecoration(
                            color: t.signalCoral.withValues(alpha: 0.18),
                            borderRadius: BorderRadius.circular(11),
                            border: Border.all(
                              color: t.signalCoral.withValues(alpha: 0.45),
                            ),
                          ),
                          child: Icon(
                            Icons.menu_rounded,
                            size: 20,
                            color: t.signalCoral,
                          ),
                        ),
                      ),
                      const SizedBox(width: 11),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  activeMod.$3,
                                  size: 14,
                                  color: t.signalCoral,
                                ),
                                const SizedBox(width: 6),
                                Flexible(
                                  child: Text(
                                    activeMod.$2,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: FolioTypography.display(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w800,
                                      color: t.contrastInk,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 2),
                            Text(
                              staff.adminRoles
                                  .map((r) => adminRoleDisplayLabel(r, l10n))
                                  .join(' · '),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: FolioTypography.mono(
                                fontSize: 9.5,
                                fontWeight: FontWeight.w700,
                                color: t.signalCoral,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.08),
                            borderRadius: BorderRadius.circular(11),
                          ),
                          child: Icon(
                            Icons.close_rounded,
                            size: 18,
                            color: t.contrastInk,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(child: buildModuleBody()),
              ],
            ),
          ),
          floatingActionButton: showStoreFab
              ? GestureDetector(
                  onTap: () => _showPackageDialog(),
                  child: Container(
                    width: 54,
                    height: 54,
                    decoration: BoxDecoration(
                      color: t.signalCoral,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: t.contrastBlock, width: 1.5),
                    ),
                    child: const Icon(
                      Icons.add_rounded,
                      color: Colors.white,
                      size: 26,
                    ),
                  ),
                )
              : null,
        );
      },
    );
  }

  Widget _buildSubPills(List<String> labels) {
    final t = context.folio;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.fromLTRB(14, 6, 14, 4),
      child: Row(
        children: List.generate(labels.length, (i) {
          final active = _subIndex == i;
          return Padding(
            padding: const EdgeInsets.only(right: 6),
            child: GestureDetector(
              onTap: () => setState(() => _subIndex = i),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: active
                      ? t.signalCoral.withValues(alpha: 0.16)
                      : t.surfaceCard,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: active ? t.signalCoral : t.borderSubtle,
                  ),
                ),
                child: Text(
                  labels[i],
                  style: FolioTypography.body(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: active ? t.signalCoral : t.inkSecondary,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _quickActionChip({
    required IconData icon,
    required String label,
    VoidCallback? onTap,
  }) {
    final t = context.folio;
    return ActionChip(
      avatar: Icon(icon, size: 15, color: t.signalCoral),
      label: Text(
        label,
        style: FolioTypography.body(
          fontSize: 11.5,
          fontWeight: FontWeight.w700,
          color: t.inkPrimary,
        ),
      ),
      backgroundColor: t.surfaceCard,
      side: BorderSide(color: t.borderSubtle),
      onPressed: onTap,
    );
  }
}
